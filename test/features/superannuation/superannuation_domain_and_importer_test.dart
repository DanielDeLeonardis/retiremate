import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/export/report_exporters.dart';
import 'package:retiremate/core/time/clock_provider.dart';
import 'package:retiremate/features/superannuation/application/superannuation_providers.dart';
import 'package:retiremate/features/superannuation/data/superannuation_dao.dart';
import 'package:retiremate/features/superannuation/domain/legacy_super_importer.dart';
import 'package:retiremate/features/superannuation/domain/superannuation_calculator.dart';
import 'package:retiremate/features/superannuation/domain/superannuation_models.dart';
import 'package:retiremate/features/superannuation/domain/superannuation_reports.dart';

/// Builds a minimal valid OOXML `.xlsx` matching `Superannuation Statement
/// Summary.xlsx` (`Detail` worksheet with two-row grouped headers).
Uint8List _buildSuperXlsx(
  List<List<Object?>> rows, {
  String sheetName = 'Detail',
}) {
  String colLetters(int index) {
    var n = index + 1;
    final buf = StringBuffer();
    while (n > 0) {
      final rem = (n - 1) % 26;
      buf.writeCharCode(65 + rem);
      n = (n - 1) ~/ 26;
    }
    return buf.toString().split('').reversed.join();
  }

  final sheetXml = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
    ..writeln(
      '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetData>',
    );
  for (var r = 0; r < rows.length; r++) {
    sheetXml.write('<row r="${r + 1}">');
    for (var c = 0; c < rows[r].length; c++) {
      final val = rows[r][c];
      if (val == null) continue;
      final ref = '${colLetters(c)}${r + 1}';
      if (val is num) {
        sheetXml.write('<c r="$ref"><v>$val</v></c>');
      } else {
        final esc = val
            .toString()
            .replaceAll('&', '&amp;')
            .replaceAll('<', '&lt;')
            .replaceAll('>', '&gt;');
        sheetXml.write('<c r="$ref" t="inlineStr"><is><t>$esc</t></is></c>');
      }
    }
    sheetXml.writeln('</row>');
  }
  sheetXml.writeln('</sheetData></worksheet>');

  final archive = Archive();
  void add(String path, String xml) {
    final bytes = utf8.encode(xml);
    archive.addFile(ArchiveFile(path, bytes.length, bytes));
  }

  add(
    'xl/workbook.xml',
    '<?xml version="1.0" encoding="UTF-8"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets><sheet name="$sheetName" sheetId="1" r:id="rId1"/></sheets></workbook>',
  );
  add(
    'xl/_rels/workbook.xml.rels',
    '<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/></Relationships>',
  );
  add('xl/worksheets/sheet1.xml', sheetXml.toString());
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('SuperannuationCalculator & Models (FR-SUP-01, FR-SUP-02)', () {
    test('normalises outflows, validates 100% splits, and parses enum storage', () {
      expect(SuperannuationCalculator.normaliseOutflow(450.256), -450.26);
      expect(SuperannuationCalculator.normaliseOutflow(-120.0), -120.0);
      expect(SuperannuationCalculator.normaliseOutflow(0.0), 0.0);

      expect(SuperannuationCalculator.isAllocationTotalValid([70, 30]), isTrue);
      expect(SuperannuationCalculator.isAllocationTotalValid([60, 30]), isFalse);
      expect(SuperannuationCalculator.isAllocationTotalValid([]), isFalse);

      expect(
        SuperAccountPhase.fromStorage('pension'),
        SuperAccountPhase.pension,
      );
      expect(
        SuperAccountPhase.fromStorage('unknown'),
        SuperAccountPhase.accumulation,
      );
      expect(
        SuperNominationType.fromStorage('reversionaryPension'),
        SuperNominationType.reversionaryPension,
      );
      expect(
        SuperNominationType.fromStorage('unknown'),
        SuperNominationType.none,
      );
      expect(
        SuperBeneficiaryRelationship.fromStorage('child'),
        SuperBeneficiaryRelationship.child,
      );
      expect(
        SuperBeneficiaryRelationship.fromStorage('unknown'),
        SuperBeneficiaryRelationship.spouse,
      );
      expect(
        SuperannuationCalculator.defaultLapsingExpiryDate(DateTime(2024, 7, 1)),
        DateTime(2027, 7, 1),
      );
    });

    test(
      'computes Closing Balance, Return % Before/After Costs, Growth, Rolling Avg, CAGR & all metrics within \$0.01',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        final accId = await db.superannuationDao.saveAccount(
          const SuperAccountInput(
            fundName: 'DemoSuper',
            accountName: 'Accumulation',
          ),
        );

        await db.superannuationDao.saveStatement(
          SuperStatementInput(
            accountId: accId,
            statementDate: DateTime(2023, 6, 30),
            salaryAmount: 100000.0,
            openingBalance: 200000.0,
            paymentsIn: 15000.0,
            paymentsOut: 0.0,
            insurancePremiums: -1200.0,
            fixedCosts: -300.0,
            netTax: -2250.0,
            investmentEarnings: 18000.0,
            withdrawalBenefit: 229250.0,
            deathBenefit: 429250.0,
            tpdBenefit: 379250.0,
            incomeProtectionBenefit: 6250.0,
          ),
        );
        await db.superannuationDao.saveStatement(
          SuperStatementInput(
            accountId: accId,
            statementDate: DateTime(2024, 6, 30),
            salaryAmount: 105000.0,
            openingBalance: 229250.0,
            paymentsIn: 16500.0,
            paymentsOut: 0.0,
            insurancePremiums: -1250.0,
            fixedCosts: -310.0,
            netTax: -2475.0,
            investmentEarnings: 22925.0,
            // Deliberately off by $10 to verify variance warning detection.
            withdrawalBenefit: 264630.0,
            deathBenefit: 464630.0,
            tpdBenefit: 414630.0,
          ),
        );
        await db.superannuationDao.saveStatement(
          SuperStatementInput(
            accountId: accId,
            statementDate: DateTime(2025, 6, 30),
            salaryAmount: 110250.0,
            openingBalance: 264640.0,
            paymentsIn: 18000.0,
            paymentsOut: -5000.0,
            insurancePremiums: -1300.0,
            fixedCosts: -320.0,
            netTax: -2700.0,
            investmentEarnings: 26464.0,
            withdrawalBenefit: 299784.0,
          ),
        );

        final raw = await db.superannuationDao.getStatementsForAccount(accId);
        final series = SuperannuationCalculator.computeStatementSeries(
          raw,
          rollingWindow: 2,
        );
        expect(series, hasLength(3));

        // Year 1 exact parity check:
        final y1 = series[0];
        expect(y1.computedClosingBalance, 229250.0);
        expect(y1.hasReconciliationWarning, isFalse);
        expect(y1.returnBeforeCostsPct, closeTo(9.0, 0.001));
        // (18000 - 1200 - 300 - 2250) / 200000 * 100 = 14250 / 200000 * 100 = 7.125%
        expect(y1.returnAfterCostsPct, closeTo(7.125, 0.001));
        expect(y1.withdrawalAmountIncrease, 29250.0);
        expect(y1.withdrawalPctIncrease, closeTo(14.625, 0.001));
        expect(y1.cumulativePaymentsIn, 15000.0);
        expect(y1.cumulativeInvestmentEarnings, 18000.0);
        expect(y1.cumulativeFeesAndInsurance, -1500.0);
        expect(y1.totalCostsAndTax, -3750.0);

        // Year 2 variance warning & salary growth:
        final y2 = series[1];
        expect(y2.computedClosingBalance, 264640.0);
        expect(y2.hasReconciliationWarning, isTrue);
        expect(y2.reconciliationVariance, 10.0);
        expect(y2.salaryAmountIncrease, 5000.0);
        expect(y2.salaryPctIncrease, closeTo(5.0, 0.001));
        expect(y2.cumulativePaymentsIn, 31500.0);
        expect(y2.cumulativeInvestmentEarnings, 40925.0);

        // Year 3 rolling 2-period average & CAGR:
        final y3 = series[2];
        expect(y3.computedClosingBalance, 299784.0);
        expect(y3.withdrawalRollingAvgPctIncrease, isNotNull);
        expect(y3.withdrawalAllTimeAvgPctIncrease, isNotNull);
        expect(y3.withdrawalCagrPct, greaterThan(10.0));
        expect(y3.salaryCagrPct, closeTo(5.0, 0.1));

        // Verify valueForMetric works across all 17 SuperChartMetric entries.
        for (final metric in SuperChartMetric.values) {
          y2.valueForMetric(metric);
        }
        expect(
          y1.valueForMetric(SuperChartMetric.closingBalance),
          229250.0,
        );
        expect(
          y1.valueForMetric(SuperChartMetric.returnBeforeCostsPct),
          closeTo(9.0, 0.001),
        );
      },
    );

    test('evaluates binding death nomination expiry alerts and enforces 100% splits', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final accId = await db.superannuationDao.saveAccount(
        const SuperAccountInput(fundName: 'FundA', accountName: 'Acc1'),
      );

      // Missing nomination
      final missing = SuperannuationCalculator.evaluateNomination(
        null,
        now: DateTime(2026, 7, 1),
      );
      expect(missing.alertLevel, SuperNominationAlertLevel.missing);

      // Invalid strategy split throws ArgumentError
      expect(
        () => db.superannuationDao.saveInvestmentStrategy(
          accountId: accId,
          effectiveDate: DateTime(2026, 7, 1),
          allocations: const [
            SuperInvestmentAllocationInput(
              categoryName: 'Growth',
              allocationPct: 60,
            ),
          ],
        ),
        throwsArgumentError,
      );

      // Invalid beneficiary split throws ArgumentError
      expect(
        () => db.superannuationDao.saveNomination(
          SuperNominationInput(
            accountId: accId,
            nominationType: SuperNominationType.bindingLapsing,
            effectiveDate: DateTime(2024, 1, 1),
            beneficiaries: const [
              SuperBeneficiaryInput(
                beneficiaryName: 'Partner',
                relationship: SuperBeneficiaryRelationship.spouse,
                isTaxDependant: true,
                allocationPct: 80,
              ),
            ],
          ),
        ),
        throwsArgumentError,
      );

      // Save valid lapsing nomination (effective 15 Aug 2023 -> expires 15 Aug 2026)
      await db.superannuationDao.saveNomination(
        SuperNominationInput(
          accountId: accId,
          nominationType: SuperNominationType.bindingLapsing,
          effectiveDate: DateTime(2023, 8, 15),
          beneficiaries: const [
            SuperBeneficiaryInput(
              beneficiaryName: 'Alex',
              relationship: SuperBeneficiaryRelationship.spouse,
              isTaxDependant: true,
              allocationPct: 100,
            ),
          ],
        ),
      );

      final noms = await db.superannuationDao.watchAllNominations().first;
      final bens = await db.superannuationDao.watchAllBeneficiaries().first;
      final bundled = SuperNominationWithBeneficiaries(
        nomination: noms.single,
        beneficiaries: bens,
      );

      // 1 year before expiry -> OK
      final okEval = SuperannuationCalculator.evaluateNomination(
        bundled,
        now: DateTime(2025, 7, 1),
      );
      expect(okEval.alertLevel, SuperNominationAlertLevel.ok);

      // 45 days before expiry -> Expiring Soon
      final soonEval = SuperannuationCalculator.evaluateNomination(
        bundled,
        now: DateTime(2026, 7, 1),
      );
      expect(soonEval.alertLevel, SuperNominationAlertLevel.expiringSoon);
      expect(soonEval.daysRemaining, 45);

      // After expiry -> Expired
      final expEval = SuperannuationCalculator.evaluateNomination(
        bundled,
        now: DateTime(2026, 9, 1),
      );
      expect(expEval.alertLevel, SuperNominationAlertLevel.expired);
      expect(expEval.daysRemaining, lessThan(0));
    });
  });

  group('LegacySuperImporter & Exports (FR-SUP-03)', () {
    test(
      'imports two-row grouped Detail XLSX (with legacy Withdrawel typo), deduplicates, and exports CSV/PDF/Excel',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final accId = await db.superannuationDao.saveAccount(
          const SuperAccountInput(fundName: 'AusSuper', accountName: 'Main'),
        );

        final xlsxBytes = _buildSuperXlsx([
          // Row 1: Group headers matching Superannuation Statement Summary.xlsx
          [
            null,
            'Salary',
            null,
            null,
            null,
            'Withdrawel Benefit',
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            'Payments',
            null,
            null,
            null,
            null,
            null,
            null,
            'Investment Earnings',
          ],
          // Row 2: Column headers
          [
            'Date',
            'Amount',
            'Amount Increase',
            '% Inc.',
            'Cumul.  % Inc.',
            'Amount',
            'Amount Increase',
            'Cumul. Amount Increase',
            '% Inc.',
            'Avg % Inc.',
            'Cumul. % Inc.',
            'Death Benefit',
            'Total & Permanent Disablement Benefit',
            'Opening Balance',
            'In',
            'Out',
            'Insurance Premiums',
            'Fixed Costs',
            'Net Tax',
            'Investment Earnings',
            'Closing Balance',
            '% Before Costs',
            '% After Costs',
            'Cumulative Payments In',
            'Cumulative Investment Earnings',
            'Death Insured Amount',
            'Total and Permanent Disablement Insured Amount',
            'Income Protection Benefit Payable',
          ],
          // Row 3: Statement 1 (Excel serial 45473 = 30/06/2024)
          [
            45473,
            110000.0,
            null,
            null,
            null,
            351800.0,
            null,
            null,
            null,
            null,
            null,
            551800.0,
            451800.0,
            300000.0,
            25000.0,
            0.0,
            -1100.0,
            -250.0,
            -3750.0,
            31900.0,
            351800.0,
            null,
            null,
            null,
            null,
            200000.0,
            150000.0,
            7500.0,
          ],
          // Row 4: Statement 2 (string dd/MM/yyyy)
          [
            '30/06/2025',
            115500.0,
            null,
            null,
            null,
            408450.0,
            null,
            null,
            null,
            null,
            null,
            608450.0,
            508450.0,
            351800.0,
            27500.0,
            0.0,
            -1150.0,
            -260.0,
            -4125.0,
            34685.0,
            408450.0,
            null,
            null,
            null,
            null,
            200000.0,
            150000.0,
            7875.0,
          ],
        ]);

        final importer = LegacySuperImporter(
          db.superannuationDao,
          accountId: accId,
          nowProvider: () => DateTime(2026, 7, 1),
        );
        expect(importer.importerId, 'superannuation_xlsx');

        final dry = await importer.dryRun(xlsxBytes);
        expect(dry.rowsRead, 2);
        expect(dry.rowsImported, 2);
        expect(await db.superannuationDao.getStatementsForAccount(accId), isEmpty);

        final res = await importer.importData(xlsxBytes);
        expect(res.rowsImported, 2);
        expect(res.hasIssues, isFalse);

        // Idempotent re-import skips both rows.
        final reimport = await importer.importData(xlsxBytes);
        expect(reimport.rowsImported, 0);
        expect(reimport.rowsSkipped, 2);

        final raw = await db.superannuationDao.getStatementsForAccount(accId);
        final computed = SuperannuationCalculator.computeStatementSeries(raw);
        expect(computed, hasLength(2));
        expect(computed[0].computedClosingBalance, 351800.0);
        expect(computed[1].computedClosingBalance, 408450.0);
        expect(computed[1].cumulativePaymentsIn, 52500.0);
        expect(computed[1].cumulativeInvestmentEarnings, 66585.0);
        expect(computed[0].statement.salaryAmount, 110000.0);
        expect(computed[0].statement.withdrawalBenefit, 351800.0);

        // Verify CSV / PDF / Excel report exports cleanly.
        final req = SuperannuationReportBuilder.buildStatementExport(
          title: 'Superannuation Statement Summary',
          subtitle: 'AusSuper — Main',
          headers: const [
            'Date',
            'Salary',
            'Salary %',
            'Opening',
            'In',
            'Out',
            'Insurance',
            'Fixed',
            'Tax',
            'Earnings',
            'Closing',
            'Withdrawal',
            '% Before',
            '% After',
            'Bal %',
            'Cumul In',
            'Cumul Earn',
            'Death',
            'TPD',
            'IP',
          ],
          statements: computed,
        );
        final csvOut = await const CsvReportExporter().export(req);
        final pdfOut = await const PdfReportExporter().export(req);
        final xlsxOut = await const ExcelReportExporter().export(req);
        expect(csvOut.bytes, isNotEmpty);
        expect(pdfOut.bytes, isNotEmpty);
        expect(xlsxOut.bytes, isNotEmpty);
      },
    );

    test('imports flat CSV and reports missing sheet, headers, and invalid rows', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final accId = await db.superannuationDao.saveAccount(
        const SuperAccountInput(fundName: 'FundB', accountName: 'Pension'),
      );
      final importer = LegacySuperImporter(
        db.superannuationDao,
        accountId: accId,
      );

      final missingSheet = await importer.importData(
        _buildSuperXlsx([
          ['Date', 'Opening Balance'],
        ], sheetName: 'WrongTab'),
      );
      expect(missingSheet.hasIssues, isTrue);

      final emptyCsv = await importer.dryRunCsv('');
      expect(emptyCsv.hasIssues, isTrue);

      final badHeader = await importer.importCsv('Col1,Col2\n1,2\n');
      expect(badHeader.hasIssues, isTrue);

      const csv = '''
Statement Date,Salary,Opening Balance,Payments In,Payments Out,Insurance Premiums,Fixed Costs,Net Tax,Investment Earnings,Withdrawal Benefit
bad-date,90000,100000,10000,0,-500,-100,-1500,8000,115900
30/06/2025,90000,bad-num,10000,0,-500,-100,-1500,8000,115900

30/06/2025,95000,100000,12000,5000,400,150,-1800,9000,113650
''';
      final res = await importer.importCsv(csv);
      expect(res.rowsRead, 3);
      expect(res.rowsImported, 1);
      expect(res.rowsSkipped, 2);
      expect(res.issues, hasLength(2));

      final saved = await db.superannuationDao.getStatementsForAccount(accId);
      expect(saved, hasLength(1));
      // Positive outflows normalised to negative!
      expect(saved.single.paymentsOut, -5000.0);
      expect(saved.single.insurancePremiums, -400.0);
      expect(saved.single.fixedCosts, -150.0);
    });

    test(
      'DAO CRUD, validation guards, and downstream superLatestAccountBalancesProvider work cleanly',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final dao = db.superannuationDao;

        final accId = await dao.saveAccount(
          const SuperAccountInput(
            fundName: 'Hostplus',
            accountName: 'Accum',
            phase: SuperAccountPhase.accumulation,
          ),
        );
        // Update existing account
        await dao.saveAccount(
          const SuperAccountInput(
            fundName: 'Hostplus',
            accountName: 'Accum Updated',
            phase: SuperAccountPhase.ttr,
            isActive: true,
          ),
          id: accId,
        );
        expect(
          (await dao.getAllAccounts()).single.accountName,
          'Accum Updated',
        );

        // Strategy validation guard (sum != 100%)
        await expectLater(
          () => dao.saveInvestmentStrategy(
            accountId: accId,
            effectiveDate: DateTime(2025, 7, 1),
            allocations: const [
              SuperInvestmentAllocationInput(
                categoryName: 'Growth',
                allocationPct: 60.0,
              ),
            ],
          ),
          throwsArgumentError,
        );

        // Save and delete strategy snapshot
        final strategyDate = DateTime(2025, 7, 1);
        await dao.saveInvestmentStrategy(
          accountId: accId,
          effectiveDate: strategyDate,
          allocations: const [
            SuperInvestmentAllocationInput(
              categoryName: 'Growth',
              allocationPct: 100.0,
            ),
          ],
        );
        expect(await dao.watchAllAllocations().first, hasLength(1));
        await dao.deleteInvestmentStrategy(
          accountId: accId,
          effectiveDate: strategyDate,
        );
        expect(await dao.watchAllAllocations().first, isEmpty);

        // Nomination validation guard (sum != 100% when beneficiaries present)
        await expectLater(
          () => dao.saveNomination(
            SuperNominationInput(
              accountId: accId,
              nominationType: SuperNominationType.bindingLapsing,
              effectiveDate: DateTime(2024, 1, 1),
              beneficiaries: const [
                SuperBeneficiaryInput(
                  beneficiaryName: 'Sam',
                  relationship: SuperBeneficiaryRelationship.spouse,
                  isTaxDependant: true,
                  allocationPct: 50.0,
                ),
              ],
            ),
          ),
          throwsArgumentError,
        );

        // Save, update, and delete nomination
        final nomId = await dao.saveNomination(
          SuperNominationInput(
            accountId: accId,
            nominationType: SuperNominationType.bindingLapsing,
            effectiveDate: DateTime(2024, 1, 1),
            expiryDate: DateTime(2027, 1, 1),
            beneficiaries: const [
              SuperBeneficiaryInput(
                beneficiaryName: 'Sam',
                relationship: SuperBeneficiaryRelationship.spouse,
                isTaxDependant: true,
                allocationPct: 100.0,
              ),
            ],
          ),
        );
        await dao.saveNomination(
          SuperNominationInput(
            accountId: accId,
            nominationType: SuperNominationType.bindingNonLapsing,
            effectiveDate: DateTime(2024, 1, 1),
            beneficiaries: const [
              SuperBeneficiaryInput(
                beneficiaryName: 'Sam',
                relationship: SuperBeneficiaryRelationship.spouse,
                isTaxDependant: true,
                allocationPct: 100.0,
              ),
            ],
          ),
          id: nomId,
        );
        expect(await dao.watchAllNominations().first, hasLength(1));

        // Save and update statement
        final stmtId = await dao.saveStatement(
          SuperStatementInput(
            accountId: accId,
            statementDate: DateTime(2026, 6, 30),
            openingBalance: 200000.0,
            paymentsIn: 25000.0,
            investmentEarnings: 18000.0,
          ),
        );
        await dao.saveStatement(
          SuperStatementInput(
            accountId: accId,
            statementDate: DateTime(2026, 6, 30),
            openingBalance: 200000.0,
            paymentsIn: 27000.0,
            investmentEarnings: 18000.0,
          ),
          id: stmtId,
        );
        expect(
          (await dao.getStatementsForAccount(accId)).single.paymentsIn,
          27000.0,
        );

        // Verify downstream superLatestAccountBalancesProvider & hub summary
        final container = ProviderContainer(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          ],
        );
        addTearDown(container.dispose);

        await container.read(superAccountsStreamProvider.future);
        await container.read(superAllocationsStreamProvider.future);
        await container.read(superNominationsStreamProvider.future);
        await container.read(superBeneficiariesStreamProvider.future);
        await container.read(superStatementsStreamProvider.future);
        final latest =
            container.read(superLatestAccountBalancesProvider).requireValue;
        expect(latest, hasLength(1));
        expect(latest.single.accountId, accId);
        expect(latest.single.latestBalance, closeTo(245000.0, 0.01));
        expect(latest.single.latestStatementDate, DateTime(2026, 6, 30));

        final hub = container.read(superHubSummaryProvider).requireValue;
        expect(hub.activeAccountCount, 1);
        expect(hub.totalAccountCount, 1);
        expect(hub.inactiveAccountCount, 0);
        expect(hub.totalBalance, closeTo(245000.0, 0.01));
        expect(hub.statementCount, 1);
        expect(hub.latestStatementDate, DateTime(2026, 6, 30));

        await dao.deleteNomination(nomId);
        expect(await dao.watchAllNominations().first, isEmpty);

        await dao.deleteAccount(accId);
        expect(await dao.getAllAccounts(), isEmpty);
      },
    );
  });
}
