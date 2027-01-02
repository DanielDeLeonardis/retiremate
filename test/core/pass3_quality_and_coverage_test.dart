import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/app_setting_keys.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/export/report_exporters.dart';
import 'package:retiremate/core/formatting/au_formatters.dart';
import 'package:retiremate/core/help/help_providers.dart';
import 'package:retiremate/core/import/au_tabular_parsers.dart';
import 'package:retiremate/core/interfaces/bank_statement_parser.dart';
import 'package:retiremate/core/interfaces/report_exporter.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/time/clock_provider.dart';
import 'package:retiremate/core/widgets/au_date_picker_field.dart';
import 'package:retiremate/features/electricity/domain/electricity_calculator.dart';
import 'package:retiremate/features/income_expense/application/income_expense_providers.dart';
import 'package:retiremate/features/income_expense/domain/income_expense_reports.dart';
import 'package:retiremate/features/income_expense/presentation/widgets/merge_reference_dialog.dart';
import 'package:retiremate/l10n/generated/app_localizations.dart';

import '../helpers/test_app_harness.dart';

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('Core Providers, Formatting & Exporters (TD-50, TD-52, TD-67)', () {
    test('help providers instantiate default implementations', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(helpContentProvider), isNotNull);
      expect(container.read(externalLinkLauncherProvider), isNotNull);
      expect(container.read(reportExportersProvider), hasLength(3));
    });

    test('AuFormatters.formatAud supports 0 and custom decimal digits', () {
      expect(AuFormatters.formatAud(-5.0, decimalDigits: 0), r'-$5');
      expect(AuFormatters.formatAud(-0.1, decimalDigits: 0), r'$0');
      expect(AuFormatters.formatAud(4000.0, decimalDigits: 0), r'$4,000');
      expect(AuFormatters.formatAud(12.345, decimalDigits: 1), r'$12.3');
    });

    test('AuTabularParsers parses flexible dates and currency amounts', () {
      expect(
        AuTabularParsers.parseFlexibleDate('15 Jul 25'),
        DateTime(2025, 7, 15),
      );
      expect(
        AuTabularParsers.parseFlexibleDate('01/07/2026'),
        DateTime(2026, 7, 1),
      );
      expect(
        AuTabularParsers.parseFlexibleDate('20260701'),
        DateTime(2026, 7, 1),
      );
      expect(
        AuTabularParsers.parseFlexibleDate('2026-07-01'),
        DateTime(2026, 7, 1),
      );
      expect(AuTabularParsers.parseFlexibleDate(''), isNull);
      expect(AuTabularParsers.parseCurrencyAmount(r'$1,234.50'), 1234.50);
      expect(AuTabularParsers.parseCurrencyAmount(''), isNull);
    });

    test('PdfReportExporter embeds Unicode Roboto font and handles ASCII fallback', () async {
      const unicodeRequest = ReportExportRequest(
        title: 'Summary – Café & Résumé — Test',
        subtitle: 'FY 2026–27 • Crème brûlée',
        headers: ['Col 1', 'Col 2'],
        rows: [
          ['àéìòù ÀÉÌÒÙ \t\n', 42.5],
          [null, 'plain'],
        ],
      );

      // Default Roboto TTF path (native Unicode, zero Helvetica warnings).
      const defaultPdf = PdfReportExporter();
      final ttfPayload = await defaultPdf.export(unicodeRequest);
      expect(ttfPayload.bytes.length, greaterThan(1000));
      expect(ttfPayload.fileName, endsWith('.pdf'));

      // Direct unit coverage of ASCII fallback helper without triggering
      // Type1 Helvetica console warnings.
      expect(
        toPdfAsciiFallback('– — ‘ ’ “ ” • … \u00A0 àéìòù ÀÉÌÒÙ ☃\t\n'),
        '- - \' \' " " * ...   aeiou AEIOU ?\t\n',
      );

      // Excel exporter with > 26 columns exercises multi-letter _colLetters.
      final wideHeaders = [for (var i = 0; i < 28; i++) 'H$i'];
      final wideRow = <Object?>[
        for (var i = 0; i < 28; i++) i == 5 ? null : i,
      ];
      const excel = ExcelReportExporter();
      final xlsxPayload = await excel.export(
        ReportExportRequest(
          title: '!!!',
          headers: wideHeaders,
          rows: [wideRow],
        ),
      );
      expect(xlsxPayload.fileName, 'retiremate_report.xlsx');
      expect(xlsxPayload.bytes, isNotEmpty);
    });

    test(
      'LedgerSortNotifier hydrates valid and malformed JSON from app_settings',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        await db.setSetting(
          AppSettingKeys.ledgerSortJson,
          '[{"field":"amount","ascending":false},{"field":"supplier","ascending":true}]',
        );
        final c1 = ProviderContainer(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
        );
        addTearDown(c1.dispose);
        c1.read(ledgerSortProvider);
        await Future<void>.delayed(const Duration(milliseconds: 40));
        expect(c1.read(ledgerSortProvider).first.field, TransactionSortField.amount);
        expect(c1.read(ledgerSortProvider).first.ascending, isFalse);

        // Malformed JSON should fall back cleanly without throwing.
        await db.setSetting(AppSettingKeys.ledgerSortJson, '{not-valid-json');
        final c2 = ProviderContainer(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
        );
        addTearDown(c2.dispose);
        c2.read(ledgerSortProvider);
        await Future<void>.delayed(const Duration(milliseconds: 40));
        expect(c2.read(ledgerSortProvider), defaultTransactionSort);
      },
    );

    test('stagedReviewViewDataProvider filters by search query', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final service = await db.incomeExpenseDao.saveService(
        name: 'Groceries',
        isInvestment: false,
        isTax: false,
        isDiscretionary: false,
      );
      final supplier = await db.incomeExpenseDao.saveSupplier(name: 'Woolies');
      final account = await db.incomeExpenseDao.saveAccount(
        accountNumber: '1234',
        accountName: 'Offset',
      );
      await db.incomeExpenseDao.saveMappingRule(
        accountId: account,
        transactionDetailsPattern: 'WOOLIES',
        supplierId: supplier,
        serviceId: service,
        defaultDescription: 'Weekly shop',
      );

      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final summary = await container
          .read(bankStatementServiceProvider)
          .stageStatements(
            startDate: DateTime(2026, 7, 1),
            endDate: DateTime(2026, 7, 31),
            rawTransactions: [
              RawBankTransaction(
                date: DateTime(2026, 7, 5),
                amount: -85.0,
                accountNumber: '1234',
                transactionType: 'EFTPOS',
                transactionDetails: 'WOOLIES METRO',
              ),
              RawBankTransaction(
                date: DateTime(2026, 7, 6),
                amount: -12.0,
                accountNumber: '1234',
                transactionType: 'EFTPOS',
                transactionDetails: 'COFFEE HUT',
              ),
            ],
            now: DateTime(2026, 7, 31),
          );

      // Listen so streams stay active.
      final sub = container.listen(
        stagedReviewViewDataProvider(summary.period.id),
        (_, _) {},
      );
      addTearDown(sub.close);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      container.read(stagedReviewQueryProvider.notifier).state = 'woolies';
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final view = container
          .read(stagedReviewViewDataProvider(summary.period.id))
          .valueOrNull;
      expect(view, isNotNull);
      expect(view!.filteredRows, hasLength(1));
      expect(view.unmappedCount, 1);
    });
  });

  group('Widget Polish & Coverage (TD-56, TD-57, TD-58, TD-65, TD-66, TD-67)', () {
    testWidgets(
      'Dashboard staleness hint, Settings ICU plurals & AuDatePickerField clock',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        await db.upsertPrimaryHousehold(
          name: 'Solo Household',
          householdType: HouseholdType.single,
          stateTerritory: 'NSW',
        );
        await db.saveLongevityAssessment(
          label: 'Baseline',
          currentAge: 62,
          biologicalSex: BiologicalSex.female,
          tableVersion: '2020-22',
          baselineExpectancyYears: 24.5,
          totalAdjustmentYears: 0,
          adjustedExpectancyYears: 24.5,
          selectedPercentile: 90,
          planningHorizonAge: 95,
          factors: const [],
        );
        final acc = await db.incomeExpenseDao.saveAccount(
          accountNumber: '999',
          accountName: 'Bank',
        );
        final sup = await db.incomeExpenseDao.saveSupplier(name: 'Shop');
        final svc = await db.incomeExpenseDao.saveService(
          name: 'Food',
          isInvestment: false,
          isTax: false,
          isDiscretionary: false,
        );
        await db.incomeExpenseDao.saveTransaction(
          datePaid: DateTime(2028, 7, 10),
          accountId: acc,
          supplierId: sup,
          serviceId: svc,
          amount: -25.0,
        );
        await db.electricityDao.saveBill(
          ElectricityBillInput(
            startDate: DateTime(2028, 7, 1),
            endDate: DateTime(2028, 9, 30),
            peakAmount: 200,
            dailySupplyAmount: 100,
          ),
        );

        tester.view.physicalSize = const Size(1280, 860);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        // Fixed year 2028 > bundled 2027 schedules -> staleness hint visible.
        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.dashboard,
            fixedNow: DateTime(2028, 7, 15),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('dashboard_rates_stale_hint')), findsOneWidget);

        // Navigate to Settings and verify singular ICU plurals (`TD-56`, `TD-75`).
        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            '1 transaction • 1 longevity snapshot • 1 electricity bill • 0 super accounts • 0 super statements',
          ),
          findsOneWidget,
        );

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets('AuDatePickerField clamps dates via clockProvider (TD-58)', (
      tester,
    ) async {
      final ctrl = TextEditingController(text: '01/01/2099');
      addTearDown(ctrl.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en', 'AU'),
            home: Scaffold(
              body: AuDatePickerField(
                controller: ctrl,
                labelText: 'Date',
                firstDate: DateTime(2020, 1, 1),
                lastDate: DateTime(2026, 12, 31),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.calendar_today_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(ctrl.text, '31/12/2026');
    });

    testWidgets(
      'MergeReferenceDialog supports search, target switching, deselect, and cancel',
      (tester) async {
        ({int targetId, List<int> sourceIds, String targetName})? dialogResult;
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en', 'AU'),
            home: Builder(
              builder: (context) => Scaffold(
                body: FilledButton(
                  onPressed: () async {
                    dialogResult = await showDialog(
                      context: context,
                      builder: (_) => const MergeReferenceDialog(
                        entityLabel: 'Services',
                        items: [
                          MergeReferenceItem(
                            id: 1,
                            name: 'Unknown',
                            transactionCount: 0,
                            locked: true,
                          ),
                          MergeReferenceItem(
                            id: 2,
                            name: 'Groceries',
                            subtitle: 'Everyday',
                            transactionCount: 4,
                          ),
                          MergeReferenceItem(
                            id: 3,
                            name: 'Supermarket',
                            subtitle: 'Duplicate',
                            transactionCount: 2,
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        // Filter to non-matching term -> empty sources message.
        await tester.enterText(
          find.byKey(const Key('merge_search_field')),
          'zzz-none',
        );
        await tester.pumpAndSettle();
        expect(find.byType(CheckboxListTile), findsNothing);

        // Filter by subtitle -> Supermarket visible.
        await tester.enterText(
          find.byKey(const Key('merge_search_field')),
          'duplicate',
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('merge_source_3')));
        await tester.pumpAndSettle();
        // Deselect source to cover unchecked branch.
        await tester.tap(find.byKey(const ValueKey('merge_source_3')));
        await tester.pumpAndSettle();

        // Switch target dropdown to id=3.
        await tester.tap(find.byKey(const Key('merge_target_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.textContaining('Supermarket').last);
        await tester.pumpAndSettle();

        // Cancel dialog.
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(dialogResult, isNull);
      },
    );

    testWidgets(
      'ReferenceRulesTab search/clear and ReportsTab custom end month & export cancel',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final acc = await db.incomeExpenseDao.saveAccount(
          accountNumber: '111',
          accountName: 'Everyday',
        );
        final sup = await db.incomeExpenseDao.saveSupplier(name: 'Telco');
        final svc = await db.incomeExpenseDao.saveService(
          name: 'Phone',
          isInvestment: false,
          isTax: true,
          isDiscretionary: false,
        );
        await db.incomeExpenseDao.saveTransaction(
          datePaid: DateTime(2026, 7, 15),
          accountId: acc,
          supplierId: sup,
          serviceId: svc,
          amount: -65.0,
        );
        await db.incomeExpenseDao.saveTransaction(
          datePaid: DateTime(2025, 8, 15),
          accountId: acc,
          supplierId: sup,
          serviceId: svc,
          amount: -60.0,
        );
        await db.incomeExpenseDao.saveDropRule(
          transactionTypePattern: 'INTERNAL TRANSFER',
          categoryPattern: 'Transfers',
        );
        final mapId = await db.incomeExpenseDao.saveMappingRule(
          accountId: acc,
          transactionDetailsPattern: 'TELCO BILL',
          supplierId: sup,
          serviceId: svc,
        );
        await db.incomeExpenseDao.saveSplitRuleWithLines(
          mappingRuleId: mapId,
          matchAmount: -65.0,
          lines: [
            (
              serviceId: svc,
              supplierIdOverride: null,
              descriptionOverride: 'Part A',
              manualReviewOverride: null,
              splitAmount: -65.0,
            ),
          ],
        );

        final fakeFiles = FakeTabularFileGateway(saveExportResult: false);
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
            tabularFileGateway: fakeFiles,
            fixedNow: DateTime(2026, 8, 1),
          ),
        );
        await tester.pumpAndSettle();

        // Summaries & Tax: exercise FY Summary multi-select & cancelled export.
        await tester.tap(find.text('Summaries & Tax'));
        await tester.pumpAndSettle();

        // Exercise Month Summary End Month dropdown + Calendar Year preset.
        await tester.tap(find.text('Current Calendar Year'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('month_end_1')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('202607').last);
        await tester.pumpAndSettle();

        // Cancelled CSV export shows cancellation snackbar.
        await tester.tap(find.byKey(const Key('export_csv_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('cancelled'), findsOneWidget);

        // Switch to Financial Year Summary and exercise FY dropdown menu.
        await tester.tap(find.text('Financial Year Summary'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_years_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_select_all')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_latest_six')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_done')));
        await tester.pumpAndSettle();

        // Switch to Reference & Rules: exercise Drop Rules & Mapping Rules
        // search + clear and Split Rules delete.
        await tester.tap(find.text('Reference & Rules'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Drop Transaction Rules'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('ref_drop_rules_search')),
          'INTERNAL',
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.clear));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Transaction Mapping Rules'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('ref_mapping_rules_search')),
          'TELCO',
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.clear));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Transaction Split Rules'));
        await tester.pumpAndSettle();
        expect(find.textContaining('TELCO BILL'), findsOneWidget);

        await disposeRetireMateTestApp(tester, db);
      },
    );
  });
}
