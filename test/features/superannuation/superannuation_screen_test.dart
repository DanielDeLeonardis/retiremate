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
import 'package:retiremate/features/superannuation/domain/superannuation_models.dart';

import '../../helpers/test_app_harness.dart';

Uint8List _minimalSuperXlsx() {
  final archive = Archive();
  void add(String path, String xml) {
    final bytes = utf8.encode(xml);
    archive.addFile(ArchiveFile(path, bytes.length, bytes));
  }

  add(
    'xl/workbook.xml',
    '<?xml version="1.0" encoding="UTF-8"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets><sheet name="Detail" sheetId="1" r:id="rId1"/></sheets></workbook>',
  );
  add(
    'xl/_rels/workbook.xml.rels',
    '<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/></Relationships>',
  );
  add(
    'xl/worksheets/sheet1.xml',
    '''<?xml version="1.0" encoding="UTF-8"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetData>
  <row r="1">
    <c r="B1" t="inlineStr"><is><t>Salary</t></is></c>
    <c r="C1" t="inlineStr"><is><t>Withdrawel Benefit</t></is></c>
    <c r="E1" t="inlineStr"><is><t>Payments</t></is></c>
  </row>
  <row r="2">
    <c r="A2" t="inlineStr"><is><t>Date</t></is></c>
    <c r="B2" t="inlineStr"><is><t>Amount</t></is></c>
    <c r="C2" t="inlineStr"><is><t>Amount</t></is></c>
    <c r="D2" t="inlineStr"><is><t>Opening Balance</t></is></c>
    <c r="E2" t="inlineStr"><is><t>In</t></is></c>
    <c r="F2" t="inlineStr"><is><t>Insurance Premiums</t></is></c>
    <c r="G2" t="inlineStr"><is><t>Fixed Costs</t></is></c>
    <c r="H2" t="inlineStr"><is><t>Net Tax</t></is></c>
    <c r="I2" t="inlineStr"><is><t>Investment Earnings</t></is></c>
  </row>
  <row r="3">
    <c r="A3" t="inlineStr"><is><t>30/06/2024</t></is></c>
    <c r="B3"><v>110000</v></c>
    <c r="C3"><v>351800</v></c>
    <c r="D3"><v>300000</v></c>
    <c r="E3"><v>25000</v></c>
    <c r="F3"><v>-1100</v></c>
    <c r="G3"><v>-250</v></c>
    <c r="H3"><v>-3750</v></c>
    <c r="I3"><v>31900</v></c>
  </row>
</sheetData></worksheet>''',
  );
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('SuperannuationScreen Widget Tests (FR-SUP-01 – FR-SUP-03)', () {
    testWidgets(
      'opens from Money Hub, manages accounts/strategies/nominations, adds/imports/exports statements, and drives dynamic charts',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final hid = await db.upsertPrimaryHousehold(
          name: 'Demo Couple',
          householdType: HouseholdType.couple,
          stateTerritory: 'VIC',
        );
        await db.addMember(
          householdId: hid,
          name: 'Alex',
          dateOfBirth: DateTime(1963, 4, 15),
          biologicalSex: BiologicalSex.female,
        );

        final fakeFiles = FakeTabularFileGateway(
          nextXlsxFile: PickedBinaryFile(
            name: 'Superannuation Statement Summary.xlsx',
            bytes: _minimalSuperXlsx(),
          ),
          nextCsvFiles: [
            PickedBinaryFile(
              name: 'super_2025.csv',
              bytes: Uint8List.fromList(
                utf8.encode(
                  'Statement Date,Salary,Opening Balance,Payments In,Insurance Premiums,Fixed Costs,Net Tax,Investment Earnings,Withdrawal Benefit\n'
                  '30/06/2025,115500,351800,27500,-1150,-260,-4125,34685,408450\n',
                ),
              ),
            ),
          ],
        );

        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.money,
            tabularFileGateway: fakeFiles,
            fixedNow: DateTime(2026, 7, 1),
          ),
        );
        await tester.pumpAndSettle();

        // Open Superannuation Tracker from Money Hub.
        expect(find.byKey(const Key('money_active_super_card')), findsOneWidget);
        await tester.tap(find.byKey(const Key('money_active_super_card')));
        await tester.pumpAndSettle();

        // Add Super Account.
        await tester.tap(find.byKey(const Key('super_add_account_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_fund_name_field')),
          'AustralianSuper',
        );
        await tester.enterText(
          find.byKey(const Key('super_account_name_field')),
          'Accumulation',
        );
        await tester.enterText(
          find.byKey(const Key('super_tax_free_field')),
          '120000',
        );
        await tester.tap(find.byKey(const Key('super_account_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Superannuation account saved.'), findsOneWidget);

        final accounts = await db.superannuationDao.getAllAccounts();
        expect(accounts, hasLength(1));
        final accId = accounts.single.id;

        // Update Investment Strategy (validate != 100%, then fix to 70/30).
        await tester.tap(find.byKey(ValueKey('manage_strategy_$accId')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_pct_0')),
          '70',
        );
        await tester.tap(find.byKey(const Key('super_strategy_save_button')));
        await tester.pumpAndSettle();
        expect(
          find.text('Investment allocations must sum to exactly 100%.'),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('super_strategy_add_row')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_strategy_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Investment strategy saved.'), findsOneWidget);

        // Manage Binding Lapsing Death Nomination (expiring soon).
        await tester.tap(find.byKey(ValueKey('manage_nomination_$accId')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_nom_effective_field')),
          '15/08/2023',
        );
        await tester.enterText(
          find.byKey(const Key('super_nom_expiry_field')),
          '15/08/2026',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_name_0')),
          'Jordan',
        );
        await tester.tap(find.byKey(const Key('super_nom_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Death benefit nomination saved.'), findsOneWidget);
        expect(find.textContaining('Expires in 45 days'), findsOneWidget);

        // Switch to Statements tab, import XLSX + CSV, and add a manual statement.
        await tester.tap(find.widgetWithText(Tab, 'Statements'));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('super_import_xlsx_button')));
        await tester.pumpAndSettle();
        expect(
          find.text('Imported 1 of 1 superannuation statements (0 skipped).'),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const Key('super_import_csv_button')));
        await tester.pumpAndSettle();

        // Add manual 2026 statement with reconciliation variance warning.
        await tester.tap(find.byKey(const Key('super_add_stmt_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_stmt_date_field')),
          '30/06/2026',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_salary_field')),
          '120000',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_in_field')),
          '30000',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_ins_field')),
          '-1200',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_fixed_field')),
          '-280',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_tax_field')),
          '-4500',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_earnings_field')),
          '38000',
        );
        await tester.enterText(
          find.byKey(const Key('super_stmt_withdrawal_field')),
          '470450',
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('super_stmt_variance_warning')),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('super_stmt_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Superannuation statement saved.'), findsOneWidget);
        expect(find.byKey(const Key('super_stmt_frozen_pane')), findsOneWidget);

        // Export CSV, PDF & Excel.
        await tester.tap(find.byKey(const Key('super_export_csv_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_export_pdf_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_export_excel_button')));
        await tester.pumpAndSettle();
        expect(fakeFiles.savedExports, hasLength(3));

        // Switch to Dynamic Charts tab and exercise dollar & % metrics + tooltip.
        await tester.tap(find.widgetWithText(Tab, 'Dynamic Charts'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('super_dynamic_line_chart')),
          findsOneWidget,
        );

        // Overlay Cumulative Payments In alongside Closing Balance.
        await tester.tap(
          find.byKey(const ValueKey('super_metric_chip_cumulativePaymentsIn')),
        );
        await tester.pumpAndSettle();

        // Switch to % metrics (Return % Before Costs + Return % After Costs).
        await tester.tap(
          find.byKey(const ValueKey('super_metric_chip_returnBeforeCostsPct')),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('super_metric_chip_returnAfterCostsPct')),
        );
        await tester.pumpAndSettle();

        // Exercise LineChart tooltip callback & 3Y range toggle.
        final lineChart = tester.widget<LineChart>(
          find.byKey(const Key('super_dynamic_line_chart')),
        );
        final tooltip = lineChart.data.lineTouchData.touchTooltipData;
        final bar0 = lineChart.data.lineBarsData[0];
        final bar1 = lineChart.data.lineBarsData[1];
        final spots = [
          LineBarSpot(bar0, 0, bar0.spots.first),
          LineBarSpot(bar1, 1, bar1.spots.first),
        ];
        expect(tooltip.getTooltipColor(spots.first), isA<Color>());
        expect(tooltip.getTooltipItems(spots), hasLength(2));

        await tester.tap(find.text('3Y'));
        await tester.pumpAndSettle();

        // Return to Statements & delete latest statement with confirmation.
        await tester.tap(find.widgetWithText(Tab, 'Statements'));
        await tester.pumpAndSettle();
        final stmts = await db.superannuationDao.getStatementsForAccount(accId);
        await tester.tap(find.byKey(ValueKey('delete_super_stmt_${stmts.last.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_destructive_button')));
        await tester.pumpAndSettle();
        expect(find.text('Superannuation statement deleted.'), findsOneWidget);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets('renders without overflow on Compact phone viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final accId = await db.superannuationDao.saveAccount(
        const SuperAccountInput(
          fundName: 'CompactSuper',
          accountName: 'Pension',
          phase: SuperAccountPhase.pension,
        ),
      );
      await db.superannuationDao.saveStatement(
        SuperStatementInput(
          accountId: accId,
          statementDate: DateTime(2026, 6, 30),
          openingBalance: 450000.0,
          paymentsOut: -22500.0,
          fixedCosts: -300.0,
          investmentEarnings: 34000.0,
        ),
      );

      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.superannuation,
          fixedNow: DateTime(2026, 7, 1),
        ),
      );
      await tester.pumpAndSettle();
      final statementsTab = find.widgetWithText(Tab, 'Statements');
      await tester.ensureVisible(statementsTab);
      await tester.tap(statementsTab);
      await tester.pumpAndSettle();

      final chartsTab = find.widgetWithText(Tab, 'Dynamic Charts');
      await tester.ensureVisible(chartsTab);
      await tester.tap(chartsTab);
      await tester.pumpAndSettle();

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets(
      'Pass 4 UX & validation: inactive accounts, strategy history/duplicates, nomination expiry/+3y/non-tax-dependant, duplicate stmt date, breakdown sum, sort/year filters & new chart metrics',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());

        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.superannuation,
            fixedNow: DateTime(2026, 7, 1),
          ),
        );
        await tester.pumpAndSettle();

        // Empty Statements tab shows direct Add Super Account CTA (`TD-73`).
        await tester.tap(find.widgetWithText(Tab, 'Statements'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_stmt_empty_add_account')));
        await tester.pumpAndSettle();

        // Exercise negative Tax-Free validator (`TD-79`) then create active account.
        await tester.enterText(
          find.byKey(const Key('super_fund_name_field')),
          'Hostplus',
        );
        await tester.enterText(
          find.byKey(const Key('super_account_name_field')),
          'Accum',
        );
        await tester.enterText(
          find.byKey(const Key('super_tax_free_field')),
          '-100',
        );
        await tester.tap(find.byKey(const Key('super_account_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Enter 0 or a positive number.'), findsOneWidget);

        await tester.enterText(
          find.byKey(const Key('super_tax_free_field')),
          '50000',
        );
        await tester.enterText(
          find.byKey(const Key('super_taxable_field')),
          '200000',
        );
        await tester.tap(find.byKey(const Key('super_account_save_button')));
        await tester.pumpAndSettle();

        // Add a second inactive account (`TD-68`).
        await db.superannuationDao.saveAccount(
          const SuperAccountInput(
            fundName: 'OldFund',
            accountName: 'Rolled Over',
            isActive: false,
          ),
        );
        final accounts = await db.superannuationDao.getAllAccounts();
        final activeId = accounts.firstWhere((a) => a.isActive).id;
        final inactiveId = accounts.firstWhere((a) => !a.isActive).id;

        // Seed 2 strategies + 2 statements across 2 years (with notes) on active account.
        await db.superannuationDao.saveInvestmentStrategy(
          accountId: activeId,
          effectiveDate: DateTime(2024, 7, 1),
          allocations: const [
            SuperInvestmentAllocationInput(
              categoryName: 'Balanced',
              allocationPct: 100.0,
            ),
          ],
        );
        await db.superannuationDao.saveStatement(
          SuperStatementInput(
            accountId: activeId,
            statementDate: DateTime(2025, 6, 30),
            openingBalance: 200000.0,
            paymentsIn: 20000.0,
            investmentEarnings: 18000.0,
            incomeProtectionBenefit: 6000.0,
            notes: 'Annual FY25 statement',
          ),
        );
        await db.superannuationDao.saveStatement(
          SuperStatementInput(
            accountId: activeId,
            statementDate: DateTime(2026, 6, 30),
            openingBalance: 238000.0,
            paymentsIn: 22000.0,
            investmentEarnings: 24000.0,
            incomeProtectionBenefit: 6500.0,
          ),
        );

        await tester.tap(find.widgetWithText(Tab, 'Accounts & Nominations'));
        await tester.pumpAndSettle();

        // Inactive account hidden by default; Show inactive chip reveals badge (`TD-68`).
        expect(find.textContaining('OldFund'), findsNothing);
        await tester.tap(find.byKey(const Key('super_show_inactive_chip')));
        await tester.pumpAndSettle();
        expect(
          find.byKey(ValueKey('super_inactive_badge_$inactiveId')),
          findsOneWidget,
        );

        // Edit active account to exercise existing-account edit path (`TD-79`).
        await tester.tap(find.byKey(ValueKey('edit_super_account_$activeId')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_account_save_button')));
        await tester.pumpAndSettle();

        // Investment Strategy dialog: presets, add row, duplicate category check,
        // total != 100% check, save newer date, then delete older history (`TD-71`).
        await tester.tap(find.byKey(ValueKey('manage_strategy_$activeId')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_strategy_date_field')),
          '01/07/2025',
        );
        await tester.tap(find.widgetWithText(ActionChip, 'Growth'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_strategy_add_row')));
        await tester.pumpAndSettle();
        // Set duplicate category name and test validator.
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_cat_1')),
          'Growth',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_pct_0')),
          '50',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_pct_1')),
          '30',
        );
        await tester.tap(find.byKey(const Key('super_strategy_save_button')));
        await tester.pumpAndSettle();
        expect(
          find.text('Each investment category can only appear once.'),
          findsNWidgets(2),
        );
        // Fix duplicate category but leave sum at 80% -> triggers 100% error.
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_cat_1')),
          'Indexed',
        );
        await tester.tap(find.byKey(const Key('super_strategy_save_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('must sum to exactly 100%'), findsOneWidget);
        // Fix to 50/50 and save.
        await tester.enterText(
          find.byKey(const ValueKey('super_strategy_pct_1')),
          '50',
        );
        await tester.tap(find.byKey(const Key('super_strategy_save_button')));
        await tester.pumpAndSettle();

        // Expand Strategy History and delete older 2024 snapshot (`TD-71`).
        final historyTile = find.byKey(
          ValueKey('super_strategy_history_$activeId'),
        );
        await tester.ensureVisible(historyTile);
        await tester.tap(historyTile);
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(
            ValueKey(
              'delete_strategy_${activeId}_${DateTime(2024, 7, 1).toIso8601String()}',
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_destructive_button')));
        await tester.pumpAndSettle();
        expect(find.text('Investment strategy deleted.'), findsOneWidget);

        // Nomination dialog: expiry < effective validation, Set +3 yrs, add & remove
        // beneficiary, non-tax dependant toggle (`TD-70`, `TD-79`).
        await tester.tap(find.byKey(ValueKey('manage_nomination_$activeId')));
        await tester.pumpAndSettle();
        // Switch nomination type to None -> Non-Binding -> Binding Lapsing to
        // exercise non-lapsing & empty-expiry branches (`TD-79`).
        await tester.tap(find.byKey(const Key('super_nom_type_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('No Nomination').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_nom_type_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Binding (Lapsing — 3 Years)').last);
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const Key('super_nom_effective_field')),
          '01/07/2025',
        );
        await tester.enterText(
          find.byKey(const Key('super_nom_expiry_field')),
          '01/07/2024',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_name_0')),
          'Adult Child',
        );
        await tester.tap(find.byKey(const Key('super_nom_save_button')));
        await tester.pumpAndSettle();
        expect(
          find.text('Expiry date must be on or after effective date.'),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('super_nom_sync_3y_button')));
        await tester.pumpAndSettle();
        // Add 2nd beneficiary, verify 100% guard, then remove 2nd beneficiary.
        await tester.tap(find.byKey(const Key('super_nom_add_beneficiary')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_name_1')),
          'Temp',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_pct_0')),
          '60',
        );
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_pct_1')),
          '20',
        );
        await tester.tap(find.byKey(const Key('super_nom_save_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('must sum to exactly 100%'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.remove_circle_outline).last);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('super_ben_pct_0')),
          '100',
        );
        // Toggle Tax Dependant chip off to surface Non-Tax Dependant chip (`TD-70`).
        await tester.tap(find.widgetWithText(FilterChip, 'Tax Dependant'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_nom_save_button')));
        await tester.pumpAndSettle();
        expect(find.textContaining('Non-Tax Dependant'), findsOneWidget);

        // Statements tab: notes tooltip, sort toggle, year filter, duplicate date
        // warning & contribution breakdown helper (`TD-72`, `TD-74`).
        await tester.tap(find.widgetWithText(Tab, 'Statements'));
        await tester.pumpAndSettle();
        final stmts = await db.superannuationDao.getStatementsForAccount(
          activeId,
        );
        expect(
          find.byKey(ValueKey('super_stmt_notes_${stmts.first.id}')),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('super_stmt_sort_button')));
        await tester.pumpAndSettle();
        expect(find.text('Oldest first'), findsOneWidget);
        await tester.tap(find.byKey(const Key('super_stmt_year_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('2025').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('super_stmt_year_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('All Years').last);
        await tester.pumpAndSettle();

        // Open Add Statement, enter duplicate date (30/06/2026) & breakdown sum.
        await tester.tap(find.byKey(const Key('super_add_stmt_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_stmt_date_field')),
          '30/06/2026',
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('super_stmt_duplicate_date_warning')),
          findsOneWidget,
        );
        final contribTile = find.text('Optional Contribution Breakdown (\$)');
        await tester.ensureVisible(contribTile);
        await tester.tap(contribTile);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('super_stmt_sg_field')),
          '15000',
        );
        await tester.pumpAndSettle();
        final applyBtn = find.byKey(
          const Key('super_stmt_apply_breakdown_button'),
        );
        await tester.ensureVisible(applyBtn);
        await tester.tap(applyBtn);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('super_stmt_breakdown_banner')),
          findsNothing,
        );
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Dynamic Charts tab: exercise new Pass 4 metrics (`TD-74`).
        await tester.tap(find.widgetWithText(Tab, 'Dynamic Charts'));
        await tester.pumpAndSettle();
        for (final m in const [
          'incomeProtection',
          'allTimeAvgPct',
          'rollingAvgPct',
          'cagrPct',
        ]) {
          final chip = find.byKey(ValueKey('super_metric_chip_$m'));
          await tester.ensureVisible(chip);
          await tester.tap(chip);
          await tester.pumpAndSettle();
        }

        await disposeRetireMateTestApp(tester, db);
      },
    );
  });
}
