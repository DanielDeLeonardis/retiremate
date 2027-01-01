import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/features/income_expense/domain/bank_statement_pipeline.dart';
import 'package:retiremate/features/income_expense/domain/bank_statement_service.dart';
import 'package:retiremate/features/income_expense/domain/nab_csv_statement_parser.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  group('NabCsvStatementParser', () {
    const parser = NabCsvStatementParser();

    test('parses NAB CSV format with %d %b %y dates, unnamed columns, and canonical signs', () {
      const sampleCsv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
31 Jul 26,-125.50,083004-111111,,DEBIT CARD,WOOLWORTHS 1234 MELBOURNE,4520.00,Groceries,Woolworths,31 Jul 26
25 Jul 26,3500.00,083004-111111,,DIRECT CREDIT,ACME CORP PAYROLL,4645.50,Income,Acme Corp,25 Jul 26
15 Jul 26,-500.00,083004-111111,,INTERNAL TRANSFER,TRANSFER TO SAVINGS,1145.50,Transfers,,15 Jul 26
''';

      expect(parser.formatId, 'nab_csv');
      expect(parser.displayName, 'NAB CSV Statement');

      final rows = parser.parse(sampleCsv);
      expect(rows, hasLength(3));
      expect(rows[0].date, DateTime(2026, 7, 31));
      expect(rows[0].amount, -125.50);
      expect(rows[0].accountNumber, '083004-111111');
      expect(rows[0].balance, 4520.00);
      expect(rows[0].merchantName, 'Woolworths');
      expect(rows[1].amount, 3500.00);
      expect(rows[2].merchantName, isNull);
    });

    test('handles empty input, alternative date formats, and rejects malformed CSVs', () {
      expect(parser.parse(''), isEmpty);
      expect(parser.parse('Date,Amount,Account Number\n'), isEmpty);

      expect(
        NabCsvStatementParser.parseStatementDate('15/07/2026'),
        DateTime(2026, 7, 15),
      );
      expect(
        NabCsvStatementParser.parseStatementDate('20260715'),
        DateTime(2026, 7, 15),
      );
      expect(
        NabCsvStatementParser.parseStatementDate('2026-07-15'),
        DateTime(2026, 7, 15),
      );
      expect(NabCsvStatementParser.parseStatementDate(''), isNull);
      expect(NabCsvStatementParser.parseAmount(r'$1,234.56'), 1234.56);
      expect(NabCsvStatementParser.parseAmount(''), isNull);

      expect(
        () => parser.parse('Foo,Bar\n1,2'),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => parser.parse(
          'Date,Amount,Account Number\nnot-a-date,abc,123',
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('BankStatementPipeline & BankStatementService (9-Stage ETL)', () {
    test('suggests next calendar month cleanly across year boundary and with no prior periods', () {
      final noPrior = BankStatementPipeline.suggestNextPeriod(
        now: DateTime(2026, 3, 15),
      );
      expect(noPrior.startDate, DateTime(2026, 2, 1));
      expect(noPrior.endDate, DateTime(2026, 2, 28));

      final decPeriod = ProcessingPeriodRow(
        id: 1,
        startDate: DateTime(2025, 12, 1),
        endDate: DateTime(2025, 12, 31),
        status: 'finalised',
        processedAt: DateTime(2026, 1, 1),
      );
      final next = BankStatementPipeline.suggestNextPeriod(
        latestFinalisedPeriod: decPeriod,
      );
      expect(next.startDate, DateTime(2026, 1, 1));
      expect(next.endDate, DateTime(2026, 1, 31));
    });

    test('stages, drops, maps, splits, re-runs idempotently after rule fixes, and commits cleanly', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final dao = db.incomeExpenseDao;
      final service = BankStatementService(dao);
      const parser = NabCsvStatementParser();

      await dao.ensureUnknownReferences();
      final acctMain = await dao.getOrCreateAccount(
        accountNumber: '083004-111111',
        accountName: 'Everyday Offset',
      );
      await dao.getOrCreateAccount(
        accountNumber: '083004-222222',
        accountName: 'Idle Savings',
      );

      final supWoolies = await dao.getOrCreateSupplier('Woolworths');
      final supEmployer = await dao.getOrCreateSupplier('Acme Corp');
      final supCafe = await dao.getOrCreateSupplier('Corner Cafe');

      final svcGroceries = await dao.getOrCreateService(name: 'Groceries');
      final svcGrossSalary = await dao.getOrCreateService(
        name: 'Gross Salary',
        isTax: true,
      );
      final svcPaygTax = await dao.getOrCreateService(
        name: 'Income Tax (PAYG)',
        isTax: true,
      );
      final svcDining = await dao.getOrCreateService(
        name: 'Dining Out',
        isDiscretionary: true,
      );

      // Drop rule for internal transfers (exact) + interest notices (contains).
      await dao.saveDropRule(
        transactionTypePattern: 'INTERNAL TRANSFER',
        categoryPattern: 'Transfers',
        matchMode: RuleMatchMode.exact,
      );
      await dao.saveDropRule(
        transactionTypePattern: 'RATE NOTICE',
        matchMode: RuleMatchMode.contains,
      );

      // Mapping rules: Woolworths + Payroll (split into Gross + PAYG Tax).
      await dao.saveMappingRule(
        priority: 10,
        transactionDetailsPattern: 'WOOLWORTHS',
        supplierId: supWoolies.id,
        serviceId: svcGroceries.id,
        defaultDescription: 'Weekly groceries',
      );
      final payrollRuleId = await dao.saveMappingRule(
        priority: 20,
        merchantNamePattern: 'Acme Corp',
        supplierId: supEmployer.id,
        serviceId: svcGrossSalary.id,
      );
      await dao.saveSplitRuleWithLines(
        mappingRuleId: payrollRuleId,
        matchAmount: 3500.00,
        lines: [
          (
            serviceId: svcGrossSalary.id,
            supplierIdOverride: null,
            descriptionOverride: 'Fortnightly gross salary',
            manualReviewOverride: false,
            splitAmount: 4500.00,
          ),
          (
            serviceId: svcPaygTax.id,
            supplierIdOverride: null,
            descriptionOverride: 'PAYG withholding tax',
            manualReviewOverride: false,
            splitAmount: -1000.00,
          ),
        ],
      );

      // CSV includes: out-of-window row (01 Aug), Woolworths, Payroll (split),
      // Internal Transfer (dropped), and unmapped Corner Cafe.
      const csv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
01 Aug 26,-10.00,083004-111111,,DEBIT CARD,OUT OF WINDOW,4510.00,Other,Other,01 Aug 26
31 Jul 26,-125.50,083004-111111,,DEBIT CARD,WOOLWORTHS 1234 MELBOURNE,4520.00,Groceries,Woolworths,31 Jul 26
25 Jul 26,3500.00,083004-111111,,DIRECT CREDIT,ACME CORP PAYROLL,4645.50,Income,Acme Corp,25 Jul 26
15 Jul 26,-500.00,083004-111111,,INTERNAL TRANSFER,TRANSFER TO SAVINGS,1145.50,Transfers,,15 Jul 26
10 Jul 26,-18.50,083004-111111,,DEBIT CARD,CORNER CAFE COFFEE,1645.50,Dining,Corner Cafe,10 Jul 26
''';

      final staged = await service.stageStatements(
        startDate: DateTime(2026, 7, 1),
        endDate: DateTime(2026, 7, 31),
        rawTransactions: parser.parse(csv),
        now: DateTime(2026, 8, 1),
      );

      // 4 rows in July window (01 Aug excluded); Payroll split into 2 -> 5 staged rows.
      expect(staged.pipelineResult.rowsInWindowCount, 4);
      expect(staged.pipelineResult.stagedRows, hasLength(5));
      expect(staged.pipelineResult.droppedCount, 1);
      expect(staged.pipelineResult.unmappedCount, 1);
      expect(staged.pipelineResult.finalCount, 4);

      // Stage 4 EOM balances: active account = 4520.00, idle account = null.
      expect(
        staged.pipelineResult.eomBalancesByAccountNumber['083004-111111'],
        4520.00,
      );
      expect(
        staged.pipelineResult.eomBalancesByAccountNumber.containsKey('083004-222222'),
        isTrue,
      );
      expect(
        staged.pipelineResult.eomBalancesByAccountNumber['083004-222222'],
        isNull,
      );

      // Verify payroll split retained canonical signs (+4500 gross, -1000 tax -> +3500 net).
      final splitRows =
          staged.pipelineResult.stagedRows.where((r) => r.isSplitChild).toList();
      expect(splitRows, hasLength(2));
      expect(splitRows[0].amount, 4500.00);
      expect(splitRows[1].amount, -1000.00);

      // Now fix the unmapped Corner Cafe rule and Re-Run idempotently!
      await dao.saveMappingRule(
        priority: 30,
        accountId: acctMain.id,
        transactionDetailsPattern: 'CORNER CAFE',
        supplierId: supCafe.id,
        serviceId: svcDining.id,
        defaultDescription: 'Morning coffee',
      );

      final rerun = await service.rerunPeriod(
        staged.period.id,
        now: DateTime(2026, 8, 1),
      );
      expect(rerun.pipelineResult.stagedRows, hasLength(5));
      expect(rerun.pipelineResult.unmappedCount, 0);

      // Re-running a second time produces identical 5 rows (no duplicates).
      final rerun2 = await service.rerunPeriod(staged.period.id);
      expect(rerun2.pipelineResult.stagedRows, hasLength(5));

      // Commit period -> inserts 4 non-dropped transactions & marks period finalised.
      final committed = await service.commitPeriod(
        staged.period.id,
        now: DateTime(2026, 8, 2),
      );
      expect(committed, 4);

      final ledger = await dao.getAllTransactionDetails();
      expect(ledger, hasLength(4));
      final netTotal = ledger.fold<double>(
        0.0,
        (sum, d) => sum + d.transaction.amount,
      );
      expect(netTotal, closeTo(3500.00 - 125.50 - 18.50, 0.001));

      // Double-commit is prevented cleanly.
      await expectLater(
        () => service.commitPeriod(staged.period.id),
        throwsA(isA<StateError>()),
      );

      // Next suggested period advances automatically to August 2026.
      final nextSuggested = await service.suggestNextPeriod();
      expect(nextSuggested.startDate, DateTime(2026, 8, 1));
      expect(nextSuggested.endDate, DateTime(2026, 8, 31));
    });
  });
}
