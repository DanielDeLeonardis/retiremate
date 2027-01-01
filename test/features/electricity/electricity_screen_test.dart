import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/io/tabular_file_gateway.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/features/electricity/domain/electricity_calculator.dart';

import '../../helpers/test_app_harness.dart';

Uint8List _minimalElectricityXlsx() {
  final archive = Archive();
  void add(String path, String xml) {
    final bytes = utf8.encode(xml);
    archive.addFile(ArchiveFile(path, bytes.length, bytes));
  }

  add('xl/workbook.xml', '''
<?xml version="1.0" encoding="UTF-8"?>
<workbook xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets><sheet name="Electricity" sheetId="1" r:id="rId1"/></sheets>
</workbook>''');
  add('xl/_rels/workbook.xml.rels', '''
<?xml version="1.0" encoding="UTF-8"?>
<Relationships><Relationship Id="rId1" Target="worksheets/sheet1.xml"/></Relationships>''');
  add('xl/worksheets/sheet1.xml', '''
<?xml version="1.0" encoding="UTF-8"?>
<worksheet><sheetData>
  <row r="1">
    <c r="A1" t="inlineStr"><is><t>Start Date</t></is></c>
    <c r="B1" t="inlineStr"><is><t>End Date</t></is></c>
    <c r="C1" t="inlineStr"><is><t>Peak</t></is></c>
    <c r="D1" t="inlineStr"><is><t>Off-peak</t></is></c>
    <c r="E1" t="inlineStr"><is><t>Daily Supply</t></is></c>
    <c r="F1" t="inlineStr"><is><t>Solar Export</t></is></c>
    <c r="G1" t="inlineStr"><is><t>Bill Releif</t></is></c>
  </row>
  <row r="2">
    <c r="A2" t="inlineStr"><is><t>01/07/2025</t></is></c>
    <c r="B2" t="inlineStr"><is><t>30/09/2025</t></is></c>
    <c r="C2"><v>410.00</v></c>
    <c r="D2"><v>350.00</v></c>
    <c r="E2"><v>138.00</v></c>
    <c r="F2"><v>-210.00</v></c>
    <c r="G2"><v>-75.00</v></c>
  </row>
</sheetData></worksheet>''');
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('ElectricityScreen Widget Tests', () {
    testWidgets(
      'opens from Money Hub, adds/edits/deletes cross-FY bill with live split preview, imports XLSX/CSV, exports FY summary, and renders charts',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        const elecCsv = '''
Start Date,End Date,Peak,Off-Peak,Daily Supply,Solar Export,Bill Relief
01/10/2025,31/12/2025,180.00,210.00,138.00,-680.00,-75.00
''';
        final fakeFiles = FakeTabularFileGateway(
          nextXlsxFile: PickedBinaryFile(
            name: 'Expenses.xlsx',
            bytes: _minimalElectricityXlsx(),
          ),
          nextCsvFiles: [
            PickedBinaryFile(
              name: 'electricity_q2.csv',
              bytes: Uint8List.fromList(utf8.encode(elecCsv)),
            ),
          ],
        );

        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.money,
            tabularFileGateway: fakeFiles,
          ),
        );
        await tester.pumpAndSettle();

        // Open Electricity Usage & Expense Tracker from Money Hub.
        await tester.tap(find.byKey(const Key('money_active_electricity_card')));
        await tester.pumpAndSettle();
        expect(
          find.widgetWithText(AppBar, 'Electricity Usage & Expense Tracker'),
          findsOneWidget,
        );
        expect(find.textContaining('No electricity bills recorded'), findsOneWidget);

        // Add a cross-30 June bill -> verify live Cross-30 June Pro-Rata Split Preview!
        await tester.tap(find.byKey(const Key('elec_add_bill_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('elec_start_date_field')),
          '15/06/2026',
        );
        await tester.enterText(
          find.byKey(const Key('elec_end_date_field')),
          '14/09/2026',
        );
        await tester.enterText(
          find.byKey(const Key('elec_retailer_field')),
          'AusGrid Energy',
        );
        await tester.enterText(
          find.byKey(const Key('elec_plan_field')),
          'Solar Saver',
        );
        await tester.enterText(
          find.byKey(const Key('elec_peak_field')),
          '380.00',
        );
        await tester.enterText(
          find.byKey(const Key('elec_offpeak_field')),
          '320.00',
        );
        await tester.enterText(
          find.byKey(const Key('elec_supply_field')),
          '138.00',
        );
        await tester.enterText(
          find.byKey(const Key('elec_solar_field')),
          '-240.00',
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('elec_live_preview_box')), findsOneWidget);
        expect(find.byKey(const Key('elec_split_preview_card')), findsOneWidget);
        expect(find.text('Cross-30 June Pro-Rata Split Preview'), findsOneWidget);

        await tester.tap(find.byKey(const Key('elec_bill_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Electricity bill saved.'), findsOneWidget);
        expect(find.text('Split across 2 FYs'), findsOneWidget);
        expect(find.text('AusGrid Energy • Solar Saver'), findsOneWidget);

        // Edit the saved bill to add Shoulder charge & kWh usage.
        final billId = (await db.electricityDao.getAllBillsWithPeriods()).single.bill.id;
        await tester.tap(find.byKey(ValueKey('edit_elec_bill_$billId')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('elec_shoulder_field')),
          '42.00',
        );
        await tester.ensureVisible(find.byKey(const Key('elec_peak_kwh_field')));
        await tester.enterText(
          find.byKey(const Key('elec_peak_kwh_field')),
          '650.0',
        );
        await tester.enterText(
          find.byKey(const Key('elec_solar_kwh_field')),
          '1200.0',
        );
        await tester.tap(find.byKey(const Key('elec_bill_save_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('650.0 kWh used'), findsOneWidget);

        // Import Expenses.xlsx and CSV bills.
        await tester.tap(find.byKey(const Key('elec_import_xlsx_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Imported 1 of 1 electricity bills'), findsOneWidget);

        await tester.tap(find.byKey(const Key('elec_import_csv_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Imported 1 of 1 electricity bills'), findsOneWidget);

        // Switch to FY Summary tab and verify FY rows, Total Result & CSV/PDF/Excel exports.
        await tester.tap(find.text('FY Summary'));
        await tester.pumpAndSettle();
        expect(find.text('30 June 2026'), findsOneWidget);
        expect(find.text('30 June 2027'), findsOneWidget);
        expect(find.text('Total Result'), findsOneWidget);

        await tester.tap(find.byKey(const Key('elec_export_csv_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('elec_export_pdf_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('elec_export_excel_button')));
        await tester.pumpAndSettle();
        expect(fakeFiles.savedExports, hasLength(3));

        // Switch to Trends & Charts tab and verify LineChart, BarChart & tooltips.
        await tester.tap(find.text('Trends & Charts'));
        await tester.pumpAndSettle();
        final lineChart = tester.widget<LineChart>(
          find.byKey(const Key('elec_daily_line_chart')),
        );
        final lineTooltip = lineChart.data.lineTouchData.touchTooltipData;
        final bar0 = lineChart.data.lineBarsData[0];
        final bar2 = lineChart.data.lineBarsData[2];
        final spots = [
          LineBarSpot(bar0, 0, bar0.spots.first),
          LineBarSpot(bar2, 2, bar2.spots.first),
        ];
        expect(lineTooltip.getTooltipColor(spots.first), isA<Color>());
        expect(lineTooltip.getTooltipItems(spots), hasLength(2));

        final barChart = tester.widget<BarChart>(
          find.byKey(const Key('elec_fy_bar_chart')),
        );
        final barTooltip = barChart.data.barTouchData.touchTooltipData;
        final group0 = barChart.data.barGroups.first;
        expect(barTooltip.getTooltipColor(group0), isA<Color>());
        expect(
          barTooltip.getTooltipItem(group0, 0, group0.barRods[0], 0)?.text,
          contains('Total Charges'),
        );
        expect(
          barTooltip.getTooltipItem(group0, 0, group0.barRods[1], 1)?.text,
          contains('Solar Offset'),
        );
        expect(
          barTooltip.getTooltipItem(group0, 0, group0.barRods[2], 2)?.text,
          contains('Net Paid'),
        );

        // Return to Bills tab and delete the first bill with confirmation.
        await tester.tap(find.text('Bills'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('delete_elec_bill_$billId')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_destructive_button')));
        await tester.pumpAndSettle();
        expect(find.text('Electricity bill deleted.'), findsOneWidget);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets('renders without overflow on Compact phone viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.electricity,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.widgetWithText(Tab, 'Bills'), findsOneWidget);
      await tester.tap(find.text('FY Summary'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Trends & Charts'));
      await tester.pumpAndSettle();

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets(
      'Bills search/sort/notes, Dialog overlap & negative validation, and net-credit chart (TD-54, TD-55, TD-60, TD-61)',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final billId = await db.electricityDao.saveBill(
          ElectricityBillInput(
            startDate: DateTime(2026, 7, 1),
            endDate: DateTime(2026, 9, 30),
            retailer: 'SolarCo',
            planName: 'Export Max',
            peakAmount: 100.0,
            offPeakAmount: 80.0,
            dailySupplyAmount: 90.0,
            solarExportAmount: -500.0,
            notes: 'High winter solar export',
          ),
        );

        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.electricity,
            fixedNow: DateTime(2026, 10, 15),
          ),
        );
        await tester.pumpAndSettle();

        // Frozen pane & bill notes tooltip icon are rendered.
        expect(find.byKey(const Key('elec_bills_frozen_pane')), findsOneWidget);
        expect(find.byKey(ValueKey('elec_bill_notes_$billId')), findsOneWidget);

        // Search filters by retailer/notes and clear button resets.
        await tester.enterText(
          find.byKey(const Key('elec_bills_search_field')),
          'SolarCo',
        );
        await tester.pumpAndSettle();
        expect(find.byKey(ValueKey('edit_elec_bill_$billId')), findsOneWidget);
        await tester.tap(find.byKey(const Key('elec_bills_clear_search')));
        await tester.pumpAndSettle();

        // Sort selector updates sort order.
        await tester.tap(find.byKey(const Key('elec_bills_sort_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Total Paid (Lowest)').last);
        await tester.pumpAndSettle();

        // Add Bill dialog warns on overlapping period and rejects negative peak.
        await tester.tap(find.byKey(const Key('elec_add_bill_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('elec_start_date_field')),
          '15/08/2026',
        );
        await tester.enterText(
          find.byKey(const Key('elec_end_date_field')),
          '15/10/2026',
        );
        await tester.enterText(
          find.byKey(const Key('elec_peak_field')),
          '-50',
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('elec_overlap_warning_banner')),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('elec_bill_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Enter 0 or a positive number.'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // FY Summary has frozen Tax Year pane.
        await tester.tap(find.text('FY Summary'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('elec_summary_frozen_pane')),
          findsOneWidget,
        );

        // Trends & Charts handles single-period line chart + negative net-credit FY bar.
        await tester.tap(find.text('Trends & Charts'));
        await tester.pumpAndSettle();
        final barChart = tester.widget<BarChart>(
          find.byKey(const Key('elec_fy_bar_chart')),
        );
        expect(barChart.data.minY, lessThan(0));

        await disposeRetireMateTestApp(tester, db);
      },
    );
  });
}
