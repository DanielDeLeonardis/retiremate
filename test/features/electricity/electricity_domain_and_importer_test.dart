import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/export/report_exporters.dart';
import 'package:retiremate/core/import/ooxml_workbook_reader.dart';
import 'package:retiremate/core/time/clock_provider.dart';
import 'package:retiremate/features/electricity/application/electricity_providers.dart';
import 'package:retiremate/features/electricity/domain/electricity_calculator.dart';
import 'package:retiremate/features/electricity/domain/electricity_reports.dart';
import 'package:retiremate/features/electricity/domain/legacy_electricity_importer.dart';

Uint8List _buildSyntheticElectricityXlsx(
  List<List<Object?>> rows, {
  String sheetName = 'Electricity',
}) {
  final sb = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
    ..writeln('<worksheet><sheetData>');
  for (var r = 0; r < rows.length; r++) {
    sb.write('<row r="${r + 1}">');
    for (var c = 0; c < rows[r].length; c++) {
      final v = rows[r][c];
      if (v == null) continue;
      final col = String.fromCharCode(65 + c);
      if (v is num) {
        sb.write('<c r="$col${r + 1}"><v>$v</v></c>');
      } else {
        sb.write('<c r="$col${r + 1}" t="inlineStr"><is><t>$v</t></is></c>');
      }
    }
    sb.writeln('</row>');
  }
  sb.writeln('</sheetData></worksheet>');

  final archive = Archive();
  void add(String path, String xml) {
    final b = utf8.encode(xml);
    archive.addFile(ArchiveFile(path, b.length, b));
  }

  add('xl/workbook.xml', '''
<?xml version="1.0" encoding="UTF-8"?>
<workbook xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets><sheet name="$sheetName" sheetId="1" r:id="rId1"/></sheets>
</workbook>''');
  add('xl/_rels/workbook.xml.rels', '''
<?xml version="1.0" encoding="UTF-8"?>
<Relationships><Relationship Id="rId1" Target="worksheets/sheet1.xml"/></Relationships>''');
  add('xl/worksheets/sheet1.xml', sb.toString());

  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  group('ElectricityCalculator', () {
    test('computes inclusive days cleanly across leap years and Australian DST', () {
      // Leap year FY2024: 1 Jul 2023 .. 30 Jun 2024 = 366 days.
      expect(
        ElectricityCalculator.inclusiveDays(
          DateTime(2023, 7, 1),
          DateTime(2024, 6, 30),
        ),
        366,
      );
      // Non-leap FY2025: 365 days.
      expect(
        ElectricityCalculator.inclusiveDays(
          DateTime(2024, 7, 1),
          DateTime(2025, 6, 30),
        ),
        365,
      );
      // Across October Australian DST start (first Sunday in Oct).
      expect(
        ElectricityCalculator.inclusiveDays(
          DateTime(2025, 10, 1),
          DateTime(2025, 10, 31),
        ),
        31,
      );
      // End before start throws ArgumentError.
      expect(
        () => ElectricityCalculator.inclusiveDays(
          DateTime(2026, 7, 10),
          DateTime(2026, 7, 5),
        ),
        throwsArgumentError,
      );
    });

    test('normalises credit inputs cleanly and computes all derived metrics', () {
      expect(ElectricityCalculator.normaliseCreditAmount(150.25), -150.25);
      expect(ElectricityCalculator.normaliseCreditAmount(-150.25), -150.25);
      expect(ElectricityCalculator.normaliseCreditAmount(0.0), 0.0);

      final input = ElectricityBillInput(
        startDate: DateTime(2025, 10, 1),
        endDate: DateTime(2025, 12, 31),
        peakAmount: 210.00,
        offPeakAmount: 290.00,
        shoulderAmount: 50.00,
        dailySupplyAmount: 138.00,
        solarExportAmount: -780.00,
        billReliefAmount: -75.00,
        creditNonBillableAmount: -20.00,
        reversedChargeAmount: -13.00,
        peakKwh: 520.0,
        offPeakKwh: 910.0,
        shoulderKwh: 170.0,
        solarExportKwh: 2600.0,
      );
      final m = input.metrics;
      expect(m.days, 92);
      expect(m.totalCharges, closeTo(688.00, 0.001));
      expect(m.totalChargeAfterSolarExport, closeTo(-92.00, 0.001));
      expect(m.totalPaid, closeTo(-200.00, 0.001));
      expect(m.avgCostPerDay, closeTo(-200.00 / 92, 0.0001));
      expect(m.avgTotalChargePerDay, closeTo(688.00 / 92, 0.0001));
      expect(m.avgChargeAfterSolarExportPerDay, closeTo(-92.00 / 92, 0.0001));
      expect(m.avgSolarExportPerDay, closeTo(-780.00 / 92, 0.0001));
      expect(m.hasUsageKwh, isTrue);
      expect(m.totalUsageKwh, closeTo(1600.0, 0.001));
      expect(m.avgUsageKwhPerDay, closeTo(1600.0 / 92, 0.0001));
      expect(m.avgSolarExportKwhPerDay, closeTo(2600.0 / 92, 0.0001));
    });

    test(r'splits cross-30 June bill into linked FY segments with exact $0.00 penny reconciliation', () {
      // 91-day bill spanning FY26 (16 days: 15..30 Jun) and FY27 (75 days: 1 Jul..13 Sep).
      // Use amounts that produce repeating decimals to prove penny-remainder reconciliation!
      final input = ElectricityBillInput(
        startDate: DateTime(2026, 6, 15),
        endDate: DateTime(2026, 9, 13),
        peakAmount: 333.33,
        offPeakAmount: 417.19,
        shoulderAmount: 55.55,
        dailySupplyAmount: 136.50,
        solarExportAmount: -211.11,
        billReliefAmount: -75.00,
        creditNonBillableAmount: -19.99,
        reversedChargeAmount: -11.11,
        peakKwh: 800.0,
        offPeakKwh: 1100.0,
        shoulderKwh: 150.0,
        solarExportKwh: 950.0,
      );
      expect(input.days, 91);

      final segments = ElectricityCalculator.splitBillAcrossFinancialYears(input);
      expect(segments, hasLength(2));
      expect(segments[0].taxYearEnd, 2026);
      expect(segments[0].startDate, DateTime(2026, 6, 15));
      expect(segments[0].endDate, DateTime(2026, 6, 30));
      expect(segments[0].days, 16);

      expect(segments[1].taxYearEnd, 2027);
      expect(segments[1].startDate, DateTime(2026, 7, 1));
      expect(segments[1].endDate, DateTime(2026, 9, 13));
      expect(segments[1].days, 75);

      // Exact $0.00 variance across every single monetary field and totalPaid!
      double sumOf(double Function(ElectricityPeriodSegment s) sel) =>
          ElectricityCalculator.roundCents(
            segments.fold<double>(0.0, (a, b) => a + sel(b)),
          );

      expect(sumOf((s) => s.peakAmount), equals(333.33));
      expect(sumOf((s) => s.offPeakAmount), equals(417.19));
      expect(sumOf((s) => s.shoulderAmount), equals(55.55));
      expect(sumOf((s) => s.dailySupplyAmount), equals(136.50));
      expect(sumOf((s) => s.solarExportAmount), equals(-211.11));
      expect(sumOf((s) => s.billReliefAmount), equals(-75.00));
      expect(sumOf((s) => s.creditNonBillableAmount), equals(-19.99));
      expect(sumOf((s) => s.reversedChargeAmount), equals(-11.11));
      expect(
        sumOf((s) => s.metrics.totalPaid),
        equals(ElectricityCalculator.roundCents(input.metrics.totalPaid)),
      );
      expect(
        (segments[0].peakKwh! + segments[1].peakKwh!),
        closeTo(800.0, 0.01),
      );
    });

    test('keeps single-FY bill as 1 segment and handles multi-year span cleanly', () {
      final single = ElectricityBillInput(
        startDate: DateTime(2026, 7, 1),
        endDate: DateTime(2026, 9, 30),
        peakAmount: 200.00,
        offPeakAmount: 150.00,
        dailySupplyAmount: 120.00,
        solarExportAmount: -90.00,
      );
      final singleSegs = ElectricityCalculator.splitBillAcrossFinancialYears(single);
      expect(singleSegs, hasLength(1));
      expect(singleSegs.single.taxYearEnd, 2027);
      expect(singleSegs.single.days, 92);

      // Multi-FY span across 3 Australian Financial Years (FY25, FY26, FY27).
      final multi = ElectricityBillInput(
        startDate: DateTime(2025, 6, 1),
        endDate: DateTime(2026, 7, 31),
        peakAmount: 1000.00,
      );
      final multiSegs = ElectricityCalculator.splitBillAcrossFinancialYears(multi);
      expect(multiSegs.map((s) => s.taxYearEnd), [2025, 2026, 2027]);
      expect(
        ElectricityCalculator.roundCents(
          multiSegs.fold(0.0, (a, b) => a + b.peakAmount),
        ),
        1000.00,
      );
    });
  });

  group('LegacyElectricityImporter, Summary Reports & Exporters', () {
    test(r'imports Expenses.xlsx (with legacy Bill Releif header), deduplicates, reconciles FY summary within $0.01, and exports CSV/PDF/Excel', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = db.electricityDao;
      final importer = LegacyElectricityImporter(
        dao,
        nowProvider: () => DateTime(2026, 7, 1),
      );

      // Synthetic dataset mirroring every column & formula of Expenses.xlsx (Electricity tab).
      // Excel serials: 45474 = 2024-07-01, 45565 = 2024-09-30, 45838 = 2025-06-30,
      // 45839 = 2025-07-01, 45930 = 2025-09-30.
      final xlsx = _buildSyntheticElectricityXlsx(const [
        [
          'Start Date',
          'End Date',
          'Peak',
          'Off-peak',
          'Daily Supply',
          'Solar Export',
          'Bill Releif',
          'Credit Non Billable Period',
          'Reversed Charge',
          'Peak kWh',
          'Solar Export kWh',
          'Retailer',
        ],
        [45474, 45565, 420.50, 380.25, 138.00, -185.75, -75.00, null, null, 980.0, 1240.0, 'AusGrid Energy'],
        // Summer bill with net negative credit + reversed charge
        ['01/10/2024', '31/12/2024', 140.00, 195.00, 138.00, -620.00, -75.00, null, -48.00, 420.0, 3100.0, 'AusGrid Energy'],
        // Cross-30 June bill spanning FY25 and FY26!
        ['16/06/2025', '15/07/2025', 150.00, 120.00, 45.00, -60.00, 0.00, -30.00, null, null, null, null],
      ]);

      final dry = await importer.dryRun(xlsx);
      expect(dry.rowsRead, 3);
      expect(dry.rowsImported, 3);
      expect(await dao.getAllPeriods(), isEmpty);

      final res = await importer.importData(xlsx);
      expect(res.rowsRead, 3);
      expect(res.rowsImported, 3);
      expect(res.rowsSkipped, 0);
      expect(res.hasIssues, isFalse);

      // Re-importing the exact same workbook is idempotent (0 new rows, 3 skipped).
      final rerun = await importer.importData(xlsx);
      expect(rerun.rowsImported, 0);
      expect(rerun.rowsSkipped, 3);

      // 2 single-FY bills + 1 split cross-FY bill = 4 normalised FY segments!
      final periods = await dao.getAllPeriods();
      expect(periods, hasLength(4));

      final summary = ElectricityReportCalculator.buildSummaryReport(periods);
      expect(summary.rows.map((r) => r.taxYearEnd), [2025, 2026]);
      expect(summary.hasUsageKwh, isTrue);

      // Grand Total reconciles exact sums across all 3 parent bills:
      // Peak: 420.50 + 140.00 + 150.00 = 710.50
      // Off-Peak: 380.25 + 195.00 + 120.00 = 695.25
      // Supply: 138.00 + 138.00 + 45.00 = 321.00
      // Total Charges = 1726.75
      // Solar: -185.75 - 620.00 - 60.00 = -865.75
      // Relief: -150.00, NonBillable: -30.00, Reversed: -48.00
      // Net Paid = 1726.75 - 865.75 - 150.00 - 30.00 - 48.00 = 633.00
      expect(summary.grandTotal.totalDays, 92 + 92 + 30);
      expect(summary.grandTotal.peakAmount, closeTo(710.50, 0.01));
      expect(summary.grandTotal.offPeakAmount, closeTo(695.25, 0.01));
      expect(summary.grandTotal.dailySupplyAmount, closeTo(321.00, 0.01));
      expect(summary.grandTotal.metrics.totalCharges, closeTo(1726.75, 0.01));
      expect(summary.grandTotal.solarExportAmount, closeTo(-865.75, 0.01));
      expect(summary.grandTotal.billReliefAmount, closeTo(-150.00, 0.01));
      expect(summary.grandTotal.creditNonBillableAmount, closeTo(-30.00, 0.01));
      expect(summary.grandTotal.reversedChargeAmount, closeTo(-48.00, 0.01));
      expect(summary.grandTotal.metrics.totalPaid, closeTo(633.00, 0.01));

      // Trend points ordered chronologically & filterable by FY.
      final allTrends = ElectricityReportCalculator.buildTrendPoints(periods);
      expect(allTrends, hasLength(4));
      final fy26Trends = ElectricityReportCalculator.buildTrendPoints(
        periods,
        filterTaxYearEnd: 2026,
      );
      expect(fy26Trends, hasLength(1));

      // Export to CSV, PDF, and Excel cleanly.
      final req = summary.toExportRequest(
        title: 'Electricity Summary',
        subtitle: 'Grouped by Australian Financial Year (1 July – 30 June)',
        headers: const [
          'Tax Year',
          'Total Days',
          'Peak',
          'Off-Peak',
          'Daily Supply',
          'Total Charges',
          'Solar Export',
          'Bill Relief',
          'Non-Billable Credit',
          'Reversed Charge',
          'Total Paid',
          'Avg Cost/Day',
          'Avg Charge/Day',
          'Avg After Solar/Day',
          'Avg Solar/Day',
        ],
        fyLabelBuilder: (y) => '30 June $y',
        grandTotalLabel: 'Total Result',
      );
      final csv = await const CsvReportExporter().export(req);
      expect(utf8.decode(csv.bytes), contains('Total Result'));
      final pdf = await const PdfReportExporter().export(req);
      expect(pdf.bytes.length, greaterThan(400));
      final excel = await const ExcelReportExporter().export(req);
      final parsed = OoxmlWorkbookReader.readBytes(excel.bytes);
      expect(parsed['Report']!.rows.length, 4); // header + 2 FYs + Total Result
    });

    test('imports CSV and handles missing sheets, bad headers, and invalid date rows gracefully', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final importer = LegacyElectricityImporter(db.electricityDao);

      // Missing sheet
      final missingRes = await importer.importData(
        _buildSyntheticElectricityXlsx(const [
          ['Start Date', 'End Date'],
        ], sheetName: 'OtherSheet'),
      );
      expect(missingRes.hasIssues, isTrue);

      // Empty CSV
      final emptyCsv = await importer.importCsv('');
      expect(emptyCsv.hasIssues, isTrue);

      // Missing headers CSV
      final badHeader = await importer.importCsv('ColA,ColB\n1,2\n');
      expect(badHeader.hasIssues, isTrue);

      // Valid + invalid rows CSV
      const csv = '''
Start Date,End Date,Peak,Off-Peak,Shoulder,Daily Supply,Solar Export,Bill Relief
bad-date,30/09/2026,100,100,0,50,-20,0
15/09/2026,01/09/2026,100,100,0,50,-20,0

01/07/2026,30/09/2026,250.00,180.00,40.00,138.00,-120.00,-75.00
''';
      final dryCsv = await importer.dryRunCsv(csv);
      expect(dryCsv.rowsRead, 3);
      expect(dryCsv.rowsImported, 1);
      expect(dryCsv.rowsSkipped, 2);
      expect(dryCsv.issues, hasLength(2));

      final importedCsv = await importer.importCsv(csv);
      expect(importedCsv.rowsImported, 1);
      final bills = await db.electricityDao.getAllBillsWithPeriods();
      expect(bills, hasLength(1));
      expect(bills.single.bill.shoulderAmount, 40.00);
    });

    test('detects overlapping billing periods in calculator and importer (TD-53, TD-54)', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      expect(
        ElectricityCalculator.datesOverlap(
          DateTime(2026, 7, 1),
          DateTime(2026, 9, 30),
          DateTime(2026, 9, 30),
          DateTime(2026, 12, 31),
        ),
        isTrue,
      );
      expect(
        ElectricityCalculator.datesOverlap(
          DateTime(2026, 7, 1),
          DateTime(2026, 9, 30),
          DateTime(2026, 10, 1),
          DateTime(2026, 12, 31),
        ),
        isFalse,
      );

      final existingId = await db.electricityDao.saveBill(
        ElectricityBillInput(
          startDate: DateTime(2026, 7, 1),
          endDate: DateTime(2026, 9, 30),
          peakAmount: 200,
          dailySupplyAmount: 100,
        ),
      );
      final rows = await db.electricityDao.watchBills().first;
      expect(
        ElectricityCalculator.findOverlappingBills(
          startDate: DateTime(2026, 9, 15),
          endDate: DateTime(2026, 12, 15),
          existingBills: rows,
        ),
        hasLength(1),
      );
      expect(
        ElectricityCalculator.findOverlappingBills(
          startDate: DateTime(2026, 9, 15),
          endDate: DateTime(2026, 12, 15),
          existingBills: rows,
          excludeBillId: existingId,
        ),
        isEmpty,
      );

      final importer = LegacyElectricityImporter(db.electricityDao);
      const overlapCsv = '''
Start Date,End Date,Peak,Off-Peak,Daily Supply
15/09/2026,15/12/2026,250.00,150.00,110.00
''';
      final res = await importer.importCsv(overlapCsv);
      expect(res.rowsImported, 1);
      expect(res.issues, hasLength(1));
      expect(res.issues.first.message, contains('Overlaps billing period'));
    });

    test(
      'Electricity providers support all sort modes, search, FY filters, and current-FY Dashboard summary',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        await db.electricityDao.saveBill(
          ElectricityBillInput(
            startDate: DateTime(2025, 1, 1),
            endDate: DateTime(2025, 3, 31),
            retailer: 'Origin',
            planName: 'Solar Boost',
            peakAmount: 200,
            offPeakAmount: 100,
            dailySupplyAmount: 90,
            solarExportAmount: -120,
            notes: 'Summer solar',
          ),
        );
        await db.electricityDao.saveBill(
          ElectricityBillInput(
            startDate: DateTime(2026, 4, 15),
            endDate: DateTime(2026, 7, 14),
            retailer: 'AGL',
            planName: 'Saver',
            peakAmount: 450,
            offPeakAmount: 250,
            dailySupplyAmount: 100,
            solarExportAmount: -50,
          ),
        );

        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          ],
        );
        addTearDown(container.dispose);

        await container.read(electricityBillsWithPeriodsProvider.future);
        await container.read(electricityAllPeriodsProvider.future);

        for (final sort in ElectricityBillSort.values) {
          container.read(electricityBillSortProvider.notifier).state = sort;
          final view =
              container.read(electricityBillsViewDataProvider).requireValue;
          expect(view.totalBillsCount, 2);
        }

        container.read(electricitySearchQueryProvider.notifier).state = 'solar';
        expect(
          container
              .read(electricityBillsViewDataProvider)
              .requireValue
              .totalBillsCount,
          1,
        );
        container.read(electricitySearchQueryProvider.notifier).state = '';

        container.read(electricitySelectedFyFilterProvider.notifier).state =
            2027;
        expect(
          container
              .read(electricityBillsViewDataProvider)
              .requireValue
              .totalBillsCount,
          1,
        );

        final fySummary =
            container.read(currentFyElectricitySummaryProvider).requireValue;
        expect(fySummary.taxYearEnd, 2027);
        expect(fySummary.billCount, 1);
        expect(fySummary.totalDays, 14);
        expect(fySummary.latestBillEndDate, DateTime(2026, 7, 14));

        // Empty current FY (clock in FY 2028) still surfaces overall latestBillEndDate.
        final emptyFyContainer = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(() => DateTime(2027, 8, 1)),
          ],
        );
        addTearDown(emptyFyContainer.dispose);
        await emptyFyContainer.read(electricityBillsWithPeriodsProvider.future);
        final emptyFy = emptyFyContainer
            .read(currentFyElectricitySummaryProvider)
            .requireValue;
        expect(emptyFy.taxYearEnd, 2028);
        expect(emptyFy.billCount, 0);
        expect(emptyFy.latestBillEndDate, DateTime(2026, 7, 14));
      },
    );
  });
}
