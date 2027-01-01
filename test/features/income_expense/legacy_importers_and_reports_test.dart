import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_backup_service.dart';
import 'package:retiremate/core/export/report_exporters.dart';
import 'package:retiremate/core/import/ooxml_workbook_reader.dart';
import 'package:retiremate/core/interfaces/report_exporter.dart';
import 'package:retiremate/features/income_expense/data/income_expense_dao.dart';
import 'package:retiremate/features/income_expense/domain/bank_statement_service.dart';
import 'package:retiremate/features/income_expense/domain/income_expense_reports.dart';
import 'package:retiremate/features/income_expense/domain/legacy_expenses_xlsx_importer.dart';
import 'package:retiremate/features/income_expense/domain/legacy_ref_data_importer.dart';
import 'package:retiremate/features/income_expense/domain/nab_csv_statement_parser.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

Uint8List _buildSyntheticExpensesXlsx(List<List<Object?>> rows) {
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
  <sheets><sheet name="Transactions" sheetId="1" r:id="rId1"/></sheets>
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

  group('LegacyRefDataCsvImporter', () {
    test('migrates ref_data CSVs, negates split amounts, skips map_id 999, and drives NAB pipeline', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = db.incomeExpenseDao;
      final importer = LegacyRefDataCsvImporter(dao);

      const bundle = RefDataCsvBundle(
        accountMappingCsv: '''
account_number,account_name
083004-111111,Offset Account
''',
        dateProcessedCsv: '''
start_date,end_date
20260601,20260630
''',
        dropTransactionMappingCsv: '''
transaction_type,category,drop_transaction_flag
INTERNAL TRANSFER,Transfers,Y
''',
        transactionMappingCsv: '''
map_id,account_number,transaction_details,merchant_name,manual_review_flag,supplier,service,description,investment,tax,split_flag
1,,INSURANCE CO,InsureCo,N,InsureCo,Car Insurance,,N,N,Y
2,,ACME PAYROLL,,N,Acme,Salary,,N,Y,Y
999,,,DUMMY,Y,Unknown,Unknown,,N,N,N
''',
        // Legacy convention: expenses positive (+800), income negative (-3500).
        transactionSplitMappingCsv: '''
map_id,amount,manual_review_flag_new,service_new,description_new,investment_new,tax_new,split_amount
1,800.00,N,,Hatchback Policy,N,N,
2,-3500.00,N,Salary,Gross Salary,N,Y,-4500.00
2,-3500.00,N,Income Tax,PAYG Tax,N,Y,1000.00
''',
      );

      final dry = await importer.dryRun(bundle);
      expect(dry.rowsImported, greaterThan(0));
      expect(await dao.getAllAccounts(), isEmpty);

      final result = await importer.importData(bundle);
      expect(result.hasIssues, isFalse);
      expect(await dao.getAllDropRules(), hasLength(1));
      expect(await dao.getAllMappingRules(), hasLength(2)); // 999 skipped
      expect(await dao.getAllSplitRulesWithLines(), hasLength(2));

      // Verify migrated rules process NAB CSV cleanly with canonical signs!
      const nabCsv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
15 Jul 26,-800.00,083004-111111,,DIRECT DEBIT,INSURANCE CO DEBIT,3000.00,Insurance,InsureCo,15 Jul 26
25 Jul 26,3500.00,083004-111111,,DIRECT CREDIT,ACME PAYROLL,6500.00,Income,Acme,25 Jul 26
''';
      final service = BankStatementService(dao);
      final suggested = await service.suggestNextPeriod();
      expect(suggested.startDate, DateTime(2026, 7, 1));
      expect(suggested.endDate, DateTime(2026, 7, 31));

      final staged = await service.stageStatements(
        startDate: suggested.startDate,
        endDate: suggested.endDate,
        rawTransactions: const NabCsvStatementParser().parse(nabCsv),
      );
      expect(staged.pipelineResult.unmappedCount, 0);
      // 1 car insurance row (disambiguated description) + 2 payroll split lines = 3 rows.
      expect(staged.pipelineResult.stagedRows, hasLength(3));
      expect(
        staged.pipelineResult.stagedRows.first.description,
        'Hatchback Policy',
      );
      expect(staged.pipelineResult.stagedRows.first.amount, -800.00);
      expect(staged.pipelineResult.stagedRows[1].amount, 4500.00);
      expect(staged.pipelineResult.stagedRows[2].amount, -1000.00);
    });
  });

  group('LegacyExpensesXlsxImporter, Reports, Exporters & Bulk Ops', () {
    test('imports Expenses.xlsx negating signs, mapping blanks to Unknown, auto-splitting mixed services, and reconciling reports', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = db.incomeExpenseDao;
      final importer = LegacyExpensesXlsxImporter(
        dao,
        nowProvider: () => DateTime(2026, 7, 1),
      );

      // Legacy convention: expenses positive (+), income negative (-).
      // Excel serial 46204 = 2026-07-01 (FY ending 30 June 2027),
      // Excel serial 46188 = 2026-06-15 (FY ending 30 June 2026).
      final xlsxBytes = _buildSyntheticExpensesXlsx([
        [
          'Date Paid',
          'Date Issued',
          'Date Applied',
          'Year Month',
          'Tax Year',
          'Account Number',
          'Account Name',
          'Supplier',
          'Provider',
          'Service',
          'Reference Number',
          'Description',
          'Investment',
          'Tax',
          'Amount',
        ],
        // Mixed service: Loan Repayment (personal non-tax) vs Loan Repayment (Investment + Tax)
        [
          46188,
          null,
          46188,
          '202606',
          2026,
          '083004-111111',
          'Offset',
          'NAB',
          null,
          'Loan Repayment',
          null,
          'Home loan',
          'N',
          'N',
          1200.00,
        ],
        [
          46188,
          null,
          46188,
          '202606',
          2026,
          '083004-111111',
          'Offset',
          'NAB',
          null,
          'Loan Repayment',
          'INV-01',
          'Investment property loan',
          'Y',
          'Y',
          950.00,
        ],
        // Work deduction (Non-Investment Tax)
        [
          46188,
          null,
          46188,
          '202606',
          2026,
          '083004-111111',
          'Offset',
          'Tax Agent Co',
          null,
          'Accounting Fees',
          null,
          'FY26 return',
          'N',
          'Y',
          320.00,
        ],
        // Legacy income (negative in legacy -> positive +4000 in RetireMate) with missing account/supplier
        [
          46204,
          null,
          46204,
          '202607',
          2027,
          null,
          null,
          null,
          'Brokerage',
          'Dividends',
          null,
          'ASX dividend',
          'Y',
          'Y',
          -4000.00,
        ],
      ]);

      final dry = await importer.dryRun(xlsxBytes);
      expect(dry.rowsRead, 4);
      expect(dry.rowsImported, 4);
      expect(dry.autoCreatedServices, contains('Loan Repayment - Investment (Tax)'));
      expect(await dao.getAllTransactionDetails(), isEmpty);

      final summary = await importer.importData(xlsxBytes);
      expect(summary.rowsImported, 4);
      expect(summary.rowsSkipped, 0);
      expect(
        summary.autoCreatedServices,
        contains('Loan Repayment - Investment (Tax)'),
      );

      final details = await dao.getAllTransactionDetails();
      expect(details, hasLength(4));

      // Verify missing account/supplier fell back to Unknown and income became +4000.
      final divRow = details.firstWhere((d) => d.service.name == 'Dividends');
      expect(divRow.account.accountName, UnknownReferenceNames.accountName);
      expect(divRow.supplier.name, UnknownReferenceNames.supplierName);
      expect(divRow.provider?.name, 'Brokerage');
      expect(divRow.transaction.amount, 4000.00);

      // Verify Month, FY, Account Summaries reconcile within $0.01.
      final monthReport = IncomeExpenseReportCalculator.buildMonthSummary(details);
      expect(monthReport.columnKeys, ['202606', '202607']);
      expect(monthReport.columnTotals['202606'], closeTo(-2470.00, 0.01));
      expect(monthReport.columnTotals['202607'], closeTo(4000.00, 0.01));
      expect(monthReport.grandTotal, closeTo(1530.00, 0.01));

      // Verify Month Start/End range filter & Financial vs Calendar Year presets.
      final fyH1 = computeMonthRangeForPreset(
        ReportPeriodPreset.currentFinancialYear,
        DateTime(2026, 3, 15),
      );
      expect(fyH1.startYearMonth, '202507');
      expect(fyH1.endYearMonth, '202606');

      final fyH2 = computeMonthRangeForPreset(
        ReportPeriodPreset.currentFinancialYear,
        DateTime(2026, 12, 30),
      );
      expect(fyH2.startYearMonth, '202607');
      expect(fyH2.endYearMonth, '202706');

      final calRange = computeMonthRangeForPreset(
        ReportPeriodPreset.currentCalendarYear,
        DateTime(2026, 12, 30),
      );
      expect(calRange.startYearMonth, '202601');
      expect(calRange.endYearMonth, '202612');

      final rangedMonthReport = IncomeExpenseReportCalculator.buildMonthSummary(
        details,
        filter: const TransactionFilter(
          startYearMonth: '202607',
          endYearMonth: '202706',
        ),
      );
      expect(rangedMonthReport.columnKeys, ['202607']);
      expect(rangedMonthReport.grandTotal, closeTo(4000.00, 0.01));

      final fyReport =
          IncomeExpenseReportCalculator.buildFinancialYearSummary(details);
      expect(fyReport.columnKeys, ['30 June 2026', '30 June 2027']);
      expect(fyReport.columnTotals['30 June 2026'], closeTo(-2470.00, 0.01));
      expect(fyReport.columnTotals['30 June 2027'], closeTo(4000.00, 0.01));

      // Verify multi-FY filter and default latest-6-years helper.
      expect(
        defaultSelectedFinancialYears([2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026]),
        {2026, 2025, 2024, 2023, 2022, 2021},
      );
      expect(defaultSelectedFinancialYears([2025, 2026]), {2026, 2025});
      expect(defaultSelectedFinancialYears(const <int>[]), isEmpty);

      final filteredFyReport =
          IncomeExpenseReportCalculator.buildFinancialYearSummary(
            details,
            filter: const TransactionFilter(taxYearEnds: {2027}),
          );
      expect(filteredFyReport.columnKeys, ['30 June 2027']);
      expect(filteredFyReport.grandTotal, closeTo(4000.00, 0.01));

      // Verify single-field and multi-field ascending/descending transaction sorting.
      final byAmountAsc = IncomeExpenseReportCalculator.applySort(details, const [
        TransactionSortCriterion(
          field: TransactionSortField.amount,
          ascending: true,
        ),
      ]);
      expect(byAmountAsc.first.transaction.amount, closeTo(-1200.00, 0.01));
      expect(byAmountAsc.last.transaction.amount, closeTo(4000.00, 0.01));

      final byYearMonthThenAmountDesc = IncomeExpenseReportCalculator.applySort(
        details,
        const [
          TransactionSortCriterion(
            field: TransactionSortField.yearMonth,
            ascending: true,
          ),
          TransactionSortCriterion(
            field: TransactionSortField.amount,
            ascending: false,
          ),
        ],
      );
      expect(byYearMonthThenAmountDesc.first.yearMonth, '202606');
      expect(
        byYearMonthThenAmountDesc.first.transaction.amount,
        closeTo(-320.00, 0.01),
      );
      expect(byYearMonthThenAmountDesc.last.yearMonth, '202607');

      // Exercise every TransactionSortField deterministically.
      for (final field in TransactionSortField.values) {
        final asc = IncomeExpenseReportCalculator.applySort(details, [
          TransactionSortCriterion(field: field, ascending: true),
        ]);
        final desc = IncomeExpenseReportCalculator.applySort(details, [
          TransactionSortCriterion(field: field, ascending: false),
        ]);
        expect(asc, hasLength(details.length));
        expect(desc, hasLength(details.length));
      }

      final acctReport =
          IncomeExpenseReportCalculator.buildAccountSummary(details);
      expect(acctReport.grandTotal, closeTo(1530.00, 0.01));

      // Verify Tax Report separates Investment vs Non-Investment cleanly for FY26.
      final taxFy26 = IncomeExpenseReportCalculator.buildTaxReport(
        details,
        taxYearEnd: 2026,
      );
      expect(taxFy26.investmentSection.totalAmount, closeTo(-950.00, 0.01));
      expect(taxFy26.investmentSection.serviceSummaries.single.serviceName,
          'Loan Repayment - Investment (Tax)');
      expect(taxFy26.nonInvestmentSection.totalAmount, closeTo(-320.00, 0.01));
      expect(taxFy26.nonInvestmentSection.serviceSummaries.single.serviceName,
          'Accounting Fees');

      // Test CSV, PDF, and Excel exporters on Tax Report.
      final exportReq = taxFy26.toExportRequest(
        title: 'Tax Report 30 June 2026',
        investmentLabel: 'Investment',
        nonInvestmentLabel: 'Non-Investment',
      );
      final csvPayload = await const CsvReportExporter().export(exportReq);
      expect(csvPayload.fileName, endsWith('.csv'));
      expect(utf8.decode(csvPayload.bytes), contains('Accounting Fees'));

      final pdfPayload = await const PdfReportExporter().export(exportReq);
      expect(pdfPayload.fileName, endsWith('.pdf'));
      expect(pdfPayload.bytes.length, greaterThan(500));

      final xlsxPayload = await const ExcelReportExporter().export(exportReq);
      expect(xlsxPayload.fileName, endsWith('.xlsx'));
      final roundTripped = OoxmlWorkbookReader.readBytes(xlsxPayload.bytes);
      expect(roundTripped['Report']!.rows.first, contains('Amount (AUD)'));

      // Bulk reassign personal Loan Repayment -> Accounting Fees updates Tax Report immediately!
      final personalLoan =
          details.firstWhere((d) => d.service.name == 'Loan Repayment');
      final accountingSvc =
          details.firstWhere((d) => d.service.name == 'Accounting Fees').service;
      await dao.bulkReassignService(
        transactionIds: [personalLoan.transaction.id],
        targetServiceId: accountingSvc.id,
      );
      final updatedDetails = await dao.getAllTransactionDetails();
      final taxAfterMove = IncomeExpenseReportCalculator.buildTaxReport(
        updatedDetails,
        taxYearEnd: 2026,
      );
      expect(
        taxAfterMove.nonInvestmentSection.totalAmount,
        closeTo(-1520.00, 0.01),
      );

      // Copy 202607 transactions to Feb 2027 (verify copy count & shifted date).
      final copied = await dao.copyTransactionsToMonth(
        sourceYearMonth: '202607',
        targetYear: 2027,
        targetMonth: 2,
      );
      expect(copied, 1);
      final afterCopy = await dao.getAllTransactionDetails();
      expect(afterCopy.any((d) => d.yearMonth == '202702'), isTrue);

      // Full v4 JSON Backup & Restore round-trip across instances!
      final backupJson = await DatabaseBackupService(db).exportToJson();
      final restoredDb = AppDatabase(NativeDatabase.memory());
      addTearDown(restoredDb.close);
      await DatabaseBackupService(restoredDb).restoreFromJson(backupJson);
      expect(
        await restoredDb.incomeExpenseDao.getAllTransactionDetails(),
        hasLength(5),
      );
    });

    test('migrates cleanly from schemaVersion 3 to 4 creating all Income & Expense tables', () async {
      final rawDb = sqlite.sqlite3.openInMemory();
      rawDb.execute('PRAGMA user_version = 3;');
      rawDb.execute('''
        CREATE TABLE household_profiles (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          household_type TEXT NOT NULL,
          state_territory TEXT NOT NULL,
          created_at INTEGER NOT NULL DEFAULT 0,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
      rawDb.execute('''
        CREATE TABLE members (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          household_id INTEGER NOT NULL REFERENCES household_profiles(id) ON DELETE CASCADE,
          name TEXT NOT NULL,
          date_of_birth INTEGER NOT NULL,
          biological_sex TEXT NOT NULL,
          created_at INTEGER NOT NULL DEFAULT 0,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
      rawDb.execute('''
        CREATE TABLE regulatory_rate_tables (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          code TEXT NOT NULL,
          name TEXT NOT NULL,
          authority TEXT NOT NULL,
          source_url TEXT NOT NULL,
          effective_from INTEGER NOT NULL,
          effective_to INTEGER NULL
        );
      ''');
      rawDb.execute('''
        CREATE TABLE regulatory_rate_values (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          rate_table_id INTEGER NOT NULL REFERENCES regulatory_rate_tables(id) ON DELETE CASCADE,
          metric_key TEXT NOT NULL,
          metric_value REAL NOT NULL
        );
      ''');
      rawDb.execute('''
        CREATE TABLE app_settings (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          setting_key TEXT NOT NULL UNIQUE,
          setting_value TEXT NOT NULL,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
      rawDb.execute('''
        CREATE TABLE abs_life_tables (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          table_version TEXT NOT NULL,
          biological_sex TEXT NOT NULL,
          age INTEGER NOT NULL,
          lx REAL NOT NULL,
          qx REAL NOT NULL,
          ex REAL NOT NULL
        );
      ''');
      rawDb.execute('''
        CREATE TABLE longevity_assessments (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          member_id INTEGER NULL REFERENCES members(id) ON DELETE SET NULL,
          label TEXT NOT NULL,
          current_age INTEGER NOT NULL,
          biological_sex TEXT NOT NULL,
          table_version TEXT NOT NULL,
          baseline_expectancy_years REAL NOT NULL,
          total_adjustment_years REAL NOT NULL,
          adjusted_expectancy_years REAL NOT NULL,
          selected_percentile INTEGER NOT NULL,
          planning_horizon_age REAL NOT NULL,
          custom_horizon_age REAL NULL,
          assessed_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
      rawDb.execute('''
        CREATE TABLE longevity_factor_inputs (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          assessment_id INTEGER NOT NULL REFERENCES longevity_assessments(id) ON DELETE CASCADE,
          factor_key TEXT NOT NULL,
          selected_option_key TEXT NOT NULL,
          year_delta REAL NOT NULL
        );
      ''');

      final db = AppDatabase(NativeDatabase.opened(rawDb));
      addTearDown(db.close);

      final unknown = await db.incomeExpenseDao.ensureUnknownReferences();
      expect(unknown.accountId, greaterThan(0));
      expect(unknown.supplierId, greaterThan(0));
      expect(unknown.serviceId, greaterThan(0));
      expect(await db.isForeignKeysEnabled(), isTrue);
    });

    test('covers full DAO update/delete paths and full 12-table v4 backup/restore round-trip', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = db.incomeExpenseDao;
      await dao.ensureUnknownReferences();

      // Account create & update
      final acctId = await dao.saveAccount(
        accountNumber: '083004-777777',
        accountName: 'Main',
      );
      await dao.saveAccount(
        id: acctId,
        accountNumber: '083004-777777',
        accountName: 'Main Everyday',
        institution: 'NAB',
      );

      // Supplier create & update
      final supId = await dao.saveSupplier(name: 'Telco');
      await dao.saveSupplier(id: supId, name: 'Telstra');

      // Provider create & update
      final provId = await dao.saveProvider(name: 'Stream');
      await dao.saveProvider(id: provId, name: 'StreamingCo');

      // Service create & update
      final svcId = await dao.saveService(
        name: 'Internet',
        isInvestment: false,
        isTax: true,
        isDiscretionary: false,
      );
      final nonCashSvcId = await dao.saveService(
        name: 'Franking Credit Only',
        isCash: false,
        isInvestment: true,
        isTax: true,
        isDiscretionary: false,
      );
      final initialServices = await dao.getAllServices();
      expect(
        initialServices.firstWhere((s) => s.id == svcId).isCash,
        isTrue,
      );
      expect(
        initialServices.firstWhere((s) => s.id == nonCashSvcId).isCash,
        isFalse,
      );
      await dao.deleteService(nonCashSvcId);
      await dao.saveService(
        id: svcId,
        name: 'Home Internet',
        isInvestment: false,
        isTax: true,
        isDiscretionary: true,
        notes: 'WFH deduction',
      );

      // Drop rule create & update (including regex mode)
      final dropId = await dao.saveDropRule(
        transactionTypePattern: 'TRANSFER',
        matchMode: RuleMatchMode.contains,
      );
      await dao.saveDropRule(
        id: dropId,
        transactionTypePattern: '^INTERNAL.*',
        categoryPattern: '',
        matchMode: RuleMatchMode.regex,
      );

      // Mapping rule create & update
      final mapId = await dao.saveMappingRule(
        priority: 50,
        accountId: acctId,
        transactionDetailsPattern: 'TELSTRA',
        supplierId: supId,
        providerId: provId,
        serviceId: svcId,
      );
      await dao.saveMappingRule(
        id: mapId,
        priority: 40,
        accountId: acctId,
        transactionDetailsPattern: 'TELSTRA BILL',
        supplierId: supId,
        providerId: provId,
        serviceId: svcId,
        defaultDescription: 'Monthly internet',
      );

      // Split rule create & update
      final splitId = await dao.saveSplitRuleWithLines(
        mappingRuleId: mapId,
        matchAmount: -99.00,
        lines: [
          (
            serviceId: svcId,
            supplierIdOverride: null,
            descriptionOverride: 'Internet half',
            manualReviewOverride: false,
            splitAmount: -99.00,
          ),
        ],
      );
      await dao.saveSplitRuleWithLines(
        id: splitId,
        mappingRuleId: mapId,
        matchAmount: -99.00,
        lines: [
          (
            serviceId: svcId,
            supplierIdOverride: supId,
            descriptionOverride: 'Internet',
            manualReviewOverride: false,
            splitAmount: -80.00,
          ),
          (
            serviceId: svcId,
            supplierIdOverride: supId,
            descriptionOverride: 'Streaming add-on',
            manualReviewOverride: true,
            splitAmount: -19.00,
          ),
        ],
      );

      // Stage a NAB CSV so processing_periods, staged_raw_transactions, and staged_transactions are populated.
      const csv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
15 Jul 26,-99.00,083004-777777,,DIRECT DEBIT,TELSTRA BILL 001,1500.00,Bills,Telstra,15 Jul 26
14 Jul 26,-50.00,083004-777777,,INTERNAL SWEEP,AUTO SWEEP,1599.00,,Bank,14 Jul 26
''';
      final svc = BankStatementService(dao);
      final stagedSummary = await svc.stageStatements(
        startDate: DateTime(2026, 7, 1),
        endDate: DateTime(2026, 7, 31),
        rawTransactions: const NabCsvStatementParser().parse(csv),
      );
      final stagedRows =
          await dao.getStagedTransactions(stagedSummary.period.id);
      expect(stagedRows, hasLength(3));
      await dao.updateStagedTransaction(
        id: stagedRows.first.id,
        description: 'Updated staged note',
        needsManualReview: false,
      );

      // Save & update a finalised transaction too.
      final txnId = await dao.saveTransaction(
        datePaid: DateTime(2026, 7, 1),
        dateIssued: DateTime(2026, 6, 30),
        accountId: acctId,
        supplierId: supId,
        providerId: provId,
        serviceId: svcId,
        description: 'Initial',
        amount: -80.0,
      );
      await dao.saveTransaction(
        id: txnId,
        datePaid: DateTime(2026, 7, 1),
        dateIssued: DateTime(2026, 6, 30),
        accountId: acctId,
        supplierId: supId,
        providerId: provId,
        serviceId: svcId,
        description: 'Edited',
        amount: -85.0,
      );

      // Full v4 JSON Backup & Restore covering EVERY single table!
      final jsonBackup = await DatabaseBackupService(db).exportToJson();
      final restoredDb = AppDatabase(NativeDatabase.memory());
      addTearDown(restoredDb.close);
      await DatabaseBackupService(restoredDb).restoreFromJson(jsonBackup);

      expect(await restoredDb.incomeExpenseDao.getAllAccounts(), hasLength(2));
      expect(await restoredDb.incomeExpenseDao.getAllSuppliers(), hasLength(2));
      expect(await restoredDb.incomeExpenseDao.getAllProviders(), hasLength(1));
      expect(await restoredDb.incomeExpenseDao.getAllServices(), hasLength(2));
      expect(await restoredDb.incomeExpenseDao.getAllDropRules(), hasLength(1));
      expect(await restoredDb.incomeExpenseDao.getAllMappingRules(), hasLength(1));
      expect(
        await restoredDb.incomeExpenseDao.getAllSplitRulesWithLines(),
        hasLength(1),
      );
      expect(
        await restoredDb.incomeExpenseDao
            .getStagedRawTransactions(stagedSummary.period.id),
        hasLength(2),
      );
      expect(
        await restoredDb.incomeExpenseDao
            .getStagedTransactions(stagedSummary.period.id),
        hasLength(3),
      );
      expect(
        await restoredDb.incomeExpenseDao.getAllTransactionDetails(),
        hasLength(1),
      );

      // Delete protection: all four reference entities block deletion while linked to transactions.
      await expectLater(
        () => dao.deleteService(svcId),
        throwsA(isA<ReferenceInUseException>()),
      );
      await expectLater(
        () => dao.deleteAccount(acctId),
        throwsA(isA<ReferenceInUseException>()),
      );
      await expectLater(
        () => dao.deleteSupplier(supId),
        throwsA(isA<ReferenceInUseException>()),
      );
      await expectLater(
        () => dao.deleteProvider(provId),
        throwsA(isA<ReferenceInUseException>()),
      );

      // Delete paths succeed once transactions & rules are removed.
      await dao.deleteTransaction(txnId);
      await dao.deleteSplitRule(splitId);
      await dao.deleteMappingRule(mapId);
      await dao.deleteDropRule(dropId);
      await dao.deleteProvider(provId);
      await dao.deleteService(svcId);
      await dao.deleteSupplier(supId);
      await dao.deleteAccount(acctId);
    });

    test(
      'merges one or more Services, Accounts, Suppliers, and Providers atomically across transactions and rules',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final dao = db.incomeExpenseDao;
        final unknown = await dao.ensureUnknownReferences();

        final acctKeep = await dao.saveAccount(
          accountNumber: '083004-100',
          accountName: 'Main Offset',
        );
        final acctDup1 = await dao.saveAccount(
          accountNumber: '083004-101',
          accountName: 'Old Offset 1',
        );
        final acctDup2 = await dao.saveAccount(
          accountNumber: '083004-102',
          accountName: 'Old Offset 2',
        );

        final supKeep = await dao.saveSupplier(name: 'Coles');
        final supDup1 = await dao.saveSupplier(name: 'COLES 0123');
        final supDup2 = await dao.saveSupplier(name: 'Coles Supermarkets');

        final provKeep = await dao.saveProvider(name: 'Bupa');
        final provDup1 = await dao.saveProvider(name: 'BUPA Health');

        final svcKeep = await dao.saveService(
          name: 'Groceries',
          isInvestment: false,
          isTax: false,
          isDiscretionary: false,
        );
        final svcDup1 = await dao.saveService(
          name: 'Supermarket',
          isInvestment: false,
          isTax: false,
          isDiscretionary: false,
        );
        final svcDup2 = await dao.saveService(
          name: 'Food Shopping',
          isInvestment: false,
          isTax: false,
          isDiscretionary: true,
        );

        final mapId = await dao.saveMappingRule(
          accountId: acctDup1,
          supplierId: supDup1,
          providerId: provDup1,
          serviceId: svcDup1,
          transactionDetailsPattern: 'COLES',
        );
        await dao.saveSplitRuleWithLines(
          mappingRuleId: mapId,
          matchAmount: -50.0,
          lines: [
            (
              serviceId: svcDup2,
              supplierIdOverride: supDup2,
              descriptionOverride: 'Split groceries',
              manualReviewOverride: null,
              splitAmount: -50.0,
            ),
          ],
        );

        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 10),
          accountId: acctDup1,
          supplierId: supDup1,
          providerId: provDup1,
          serviceId: svcDup1,
          amount: -80.0,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 12),
          accountId: acctDup2,
          supplierId: supDup2,
          providerId: provDup1,
          serviceId: svcDup2,
          amount: -45.0,
        );

        // Merge multiple sources (plus unknown ID to prove Unknown is never deleted).
        final svcRes = await dao.mergeServices(
          sourceIds: [svcDup1, svcDup2, unknown.serviceId],
          targetId: svcKeep,
        );
        expect(svcRes.mergedSourceCount, 2);
        expect(svcRes.updatedTransactionsCount, 2);

        final acctRes = await dao.mergeAccounts(
          sourceIds: [acctDup1, acctDup2, unknown.accountId],
          targetId: acctKeep,
        );
        expect(acctRes.mergedSourceCount, 2);
        expect(acctRes.updatedTransactionsCount, 2);

        final supRes = await dao.mergeSuppliers(
          sourceIds: [supDup1, supDup2, unknown.supplierId],
          targetId: supKeep,
        );
        expect(supRes.mergedSourceCount, 2);
        expect(supRes.updatedTransactionsCount, 2);

        final provRes = await dao.mergeProviders(
          sourceIds: [provDup1],
          targetId: provKeep,
        );
        expect(provRes.mergedSourceCount, 1);
        expect(provRes.updatedTransactionsCount, 2);

        // Verify all transactions now point to the kept target records.
        final txns = await dao.getAllTransactionDetails();
        expect(txns, hasLength(2));
        for (final t in txns) {
          expect(t.service.id, svcKeep);
          expect(t.account.id, acctKeep);
          expect(t.supplier.id, supKeep);
          expect(t.provider?.id, provKeep);
        }

        // Verify mapping rules and split lines were repointed too.
        final rules = await dao.getAllMappingRules();
        expect(rules.single.accountId, acctKeep);
        expect(rules.single.supplierId, supKeep);
        expect(rules.single.providerId, provKeep);
        expect(rules.single.serviceId, svcKeep);

        final splits = await dao.getAllSplitRulesWithLines();
        expect(splits.single.lines.single.serviceId, svcKeep);
        expect(splits.single.lines.single.supplierIdOverride, supKeep);

        // Verify merged source records were removed while Unknown remained intact.
        final remainingServices = await dao.getAllServices();
        expect(
          remainingServices.map((s) => s.id),
          containsAll([svcKeep, unknown.serviceId]),
        );
        expect(remainingServices.map((s) => s.id), isNot(contains(svcDup1)));
        expect(remainingServices.map((s) => s.id), isNot(contains(svcDup2)));
      },
    );

    test(
      'blocks re-staging or deleting finalised periods and allows discarding uncommitted periods (TD-27, TD-30)',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final service = BankStatementService(dao);

        const csv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
15 Jul 26,-55.00,083004-111111,,DEBIT CARD,LOCAL CAFE,1200.00,Food,Local Cafe,15 Jul 26
''';
        final parsed = const NabCsvStatementParser().parse(csv);

        final staged = await service.stageStatements(
          startDate: DateTime(2026, 7, 1),
          endDate: DateTime(2026, 7, 31),
          rawTransactions: parsed,
        );
        expect(staged.period.status, ProcessingPeriodStatus.inReview.name);

        // Discarding an uncommitted staged period removes it cleanly.
        await dao.deleteProcessingPeriod(staged.period.id);
        expect(await dao.getAllProcessingPeriods(), isEmpty);

        // Re-stage, commit & finalise, then verify both re-staging & delete are blocked.
        final staged2 = await service.stageStatements(
          startDate: DateTime(2026, 7, 1),
          endDate: DateTime(2026, 7, 31),
          rawTransactions: parsed,
        );
        final committed = await service.commitPeriod(staged2.period.id);
        expect(committed, 1);

        await expectLater(
          () => service.stageStatements(
            startDate: DateTime(2026, 7, 1),
            endDate: DateTime(2026, 7, 31),
            rawTransactions: parsed,
          ),
          throwsStateError,
        );
        await expectLater(
          () => dao.deleteProcessingPeriod(staged2.period.id),
          throwsStateError,
        );
      },
    );

    test(
      'PdfReportExporter sanitises non-WinAnsi Unicode punctuation cleanly (TD-29)',
      () async {
        const req = ReportExportRequest(
          title: 'Tax Report — 2026–2027 • “Aussie” Summary',
          subtitle: 'FY 2026–27\u00A0•\u00A0‘Net’',
          headers: ['Service', 'Notes', 'Amount'],
          rows: [
            ['Groceries – Weekly', 'Café’s “special” — item…', '-\$120.50'],
          ],
        );
        final payload = await const PdfReportExporter().export(req);
        expect(payload.fileName, endsWith('.pdf'));
        expect(payload.bytes.length, greaterThan(400));
      },
    );

    test(
      'covers LegacyRefDataCsvImporter & LegacyExpensesXlsxImporter validation and fallback branches (TD-49)',
      () async {
        // Pure helpers
        expect(parseLegacyBoolFlag(true), isTrue);
        expect(parseLegacyBoolFlag(false), isFalse);
        expect(parseLegacyBoolFlag(null), isFalse);
        expect(
          formatSplitServiceName(
            'Loan',
            isInvestment: true,
            isTax: false,
            hasMixedTags: true,
          ),
          'Loan - Investment',
        );
        expect(
          formatSplitServiceName(
            'Loan',
            isInvestment: false,
            isTax: true,
            hasMixedTags: true,
          ),
          'Loan (Tax)',
        );

        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final dao = db.incomeExpenseDao;
        final refImporter = LegacyRefDataCsvImporter(dao);

        const messyBundle = RefDataCsvBundle(
          accountMappingCsv: '''
account_number,account_name
,Missing Number
083004-900001,

''',
          dateProcessedCsv: '''
start_date,end_date
not_a_date,20260630
20260501,20260531
''',
          dropTransactionMappingCsv: '''
transaction_type,category,drop_transaction_flag
,EmptyType,Y
SKIPPED,Cat,N
SWEEP,Transfers,Y
SWEEP,Transfers,Y
''',
          transactionMappingCsv: '''
map_id,account_number,transaction_details,merchant_name,manual_review_flag,supplier,service,description,investment,tax,split_flag
10,,,,N,Sup,Svc,,N,N,N
11,,MIXED SVC,,N,,MixedSvc,,Y,N,N
12,,MIXED SVC TAX,,N,Sup2,MixedSvc,,N,Y,N
13,,BLANK REF,,N,,,,N,N,N
''',
          transactionSplitMappingCsv: '''
map_id,amount,manual_review_flag_new,service_new,description_new,investment_new,tax_new,split_amount
bad,100,N,Svc,Desc,N,N,100
777,50.00,N,Svc,Missing parent rule,N,N,50.00
''',
        );
        final refResult = await refImporter.importData(messyBundle);
        expect(refResult.hasIssues, isTrue);
        expect(refResult.issues.length, greaterThanOrEqualTo(4));
        expect(
          refResult.autoCreatedServices,
          containsAll(['MixedSvc - Investment', 'MixedSvc (Tax)']),
        );

        // Re-importing the same map_id updates in place via legacyMapId lookup.
        final refUpdateResult = await refImporter.importData(
          const RefDataCsvBundle(
            accountMappingCsv: 'account_number,account_name\n', // header-only
            transactionMappingCsv: '''
map_id,account_number,transaction_details,merchant_name,manual_review_flag,supplier,service,description,investment,tax,split_flag
11,,MIXED SVC UPDATED,,N,Sup1,MixedSvc,Updated desc,Y,N,N
''',
          ),
        );
        expect(refUpdateResult.rowsImported, 1);

        // LegacyExpensesXlsxImporter error & edge branches
        final xlsxImporter = LegacyExpensesXlsxImporter(dao);

        // 1. Missing worksheet name
        final missingSheetImporter = LegacyExpensesXlsxImporter(
          dao,
          sheetName: 'DoesNotExist',
        );
        final missingSheetRes = await missingSheetImporter.importData(
          _buildSyntheticExpensesXlsx(const [
            ['Date Paid', 'Amount'],
          ]),
        );
        expect(missingSheetRes.hasIssues, isTrue);

        // 2. Missing required headers
        final badHeaderRes = await xlsxImporter.importData(
          _buildSyntheticExpensesXlsx(const [
            ['SomeCol', 'OtherCol'],
            ['a', 'b'],
          ]),
        );
        expect(badHeaderRes.hasIssues, isTrue);

        // 3. Invalid dates, non-numeric amounts, blank rows, account name without number,
        //    blank service -> Unknown, string date & string amount, whole-double cell
        final edgeRes = await xlsxImporter.importData(
          _buildSyntheticExpensesXlsx(const [
            [
              'Date Paid',
              'Account Number',
              'Account Name',
              'Supplier',
              'Service',
              'Reference Number',
              'Amount',
            ],
            [null, null, null, null, null, null, null], // blank row skipped
            ['bad-date', '111', 'Acc', 'Sup', 'Svc', 100.0, 50.0],
            ['15 Jul 26', '111', 'Acc', 'Sup', 'Svc', 101.0, 'not-a-number'],
            ['15 Jul 26', null, 'Cash Wallet', 'Corner Shop', null, 42.0, '-\$25.50'],
          ]),
        );
        expect(edgeRes.rowsRead, 3);
        expect(edgeRes.rowsSkipped, 2);
        expect(edgeRes.rowsImported, 1);
        expect(edgeRes.issues, hasLength(2));
        final savedTxns = await dao.getAllTransactionDetails();
        expect(savedTxns.single.account.accountName, 'Cash Wallet');
        expect(savedTxns.single.service.name, UnknownReferenceNames.serviceName);
        expect(savedTxns.single.transaction.referenceNumber, '42');
        expect(savedTxns.single.transaction.amount, closeTo(25.50, 0.01));
      },
    );
  });
}
