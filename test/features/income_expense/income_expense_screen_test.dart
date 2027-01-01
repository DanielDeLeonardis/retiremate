import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/features/income_expense/application/income_expense_file_gateway.dart';

import '../../helpers/test_app_harness.dart';

Uint8List _minimalExpensesXlsx() {
  final archive = Archive();
  void add(String path, String xml) {
    final bytes = utf8.encode(xml);
    archive.addFile(ArchiveFile(path, bytes.length, bytes));
  }

  add('xl/workbook.xml', '''
<?xml version="1.0" encoding="UTF-8"?>
<workbook xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
  <sheets><sheet name="Transactions" sheetId="1" r:id="rId1"/></sheets>
</workbook>''');
  add('xl/_rels/workbook.xml.rels', '''
<?xml version="1.0" encoding="UTF-8"?>
<Relationships><Relationship Id="rId1" Target="worksheets/sheet1.xml"/></Relationships>''');
  add('xl/worksheets/sheet1.xml', '''
<?xml version="1.0" encoding="UTF-8"?>
<worksheet><sheetData>
  <row r="1">
    <c r="A1" t="inlineStr"><is><t>Date Paid</t></is></c>
    <c r="B1" t="inlineStr"><is><t>Service</t></is></c>
    <c r="C1" t="inlineStr"><is><t>Supplier</t></is></c>
    <c r="D1" t="inlineStr"><is><t>Investment</t></is></c>
    <c r="E1" t="inlineStr"><is><t>Tax</t></is></c>
    <c r="F1" t="inlineStr"><is><t>Amount</t></is></c>
  </row>
  <row r="2">
    <c r="A2"><v>46204</v></c>
    <c r="B2" t="inlineStr"><is><t>Loan Repayment</t></is></c>
    <c r="C2" t="inlineStr"><is><t>NAB</t></is></c>
    <c r="D2" t="inlineStr"><is><t>N</t></is></c>
    <c r="E2" t="inlineStr"><is><t>N</t></is></c>
    <c r="F2"><v>1000</v></c>
  </row>
  <row r="3">
    <c r="A3"><v>46204</v></c>
    <c r="B3" t="inlineStr"><is><t>Loan Repayment</t></is></c>
    <c r="C3" t="inlineStr"><is><t>NAB</t></is></c>
    <c r="D3" t="inlineStr"><is><t>Y</t></is></c>
    <c r="E3" t="inlineStr"><is><t>Y</t></is></c>
    <c r="F3"><v>800</v></c>
  </row>
</sheetData></worksheet>''');
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('IncomeExpenseScreen Widget Tests', () {
    testWidgets('opens from Money Hub and supports Ledger CRUD, filtering, bulk move & copy period', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final dao = db.incomeExpenseDao;
      await dao.ensureUnknownReferences();
      final acct = await dao.getOrCreateAccount(
        accountNumber: '083004-111111',
        accountName: 'Offset Account',
      );
      final supp = await dao.getOrCreateSupplier('Woolworths');
      final svcGroc = await dao.getOrCreateService(name: 'Groceries');
      await dao.getOrCreateService(
        name: 'Tax Accounting',
        isTax: true,
        isDiscretionary: true,
      );
      await dao.saveTransaction(
        datePaid: DateTime(2026, 7, 10),
        accountId: acct.id,
        supplierId: supp.id,
        serviceId: svcGroc.id,
        description: 'Weekly shop',
        amount: -140.00,
      );

      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, initialLocation: AppRoutes.money),
      );
      await tester.pumpAndSettle();

      // Open Income & Expense Tracker from Money Hub.
      await tester.tap(find.text('Income & Expense Tracker'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(AppBar, 'Income & Expense Tracker'), findsOneWidget);
      expect(find.text('Weekly shop'), findsOneWidget);
      // Empty optional columns (Date Issued, Provider, Ref #) render clean em-dash (never UTF-8 mojibake).
      expect(find.text('\u2014'), findsNWidgets(3));
      expect(find.textContaining('â'), findsNothing);

      // Add a new income transaction via dialog.
      await tester.tap(find.byKey(const Key('add_transaction_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('txn_description_field')),
        'ASX Dividend',
      );
      await tester.enterText(
        find.byKey(const Key('txn_amount_field')),
        '500.00',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Transaction saved.'), findsOneWidget);
      expect(find.text('ASX Dividend'), findsOneWidget);

      // Search filter narrows rows cleanly (after debounce) and Clear Filters restores them.
      await tester.enterText(
        find.byKey(const Key('ledger_search_field')),
        'Dividend',
      );
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();
      expect(find.text('Weekly shop'), findsNothing);
      await tester.tap(find.text('Clear Filters'));
      await tester.pumpAndSettle();
      expect(find.text('Weekly shop'), findsOneWidget);

      // Tap a transaction row to open the full Transaction Details dialog.
      await tester.tap(find.text('Weekly shop'));
      await tester.pumpAndSettle();
      expect(find.text('Transaction Details'), findsOneWidget);
      expect(find.text('083004-111111'), findsWidgets);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      // Select first row checkbox and bulk move to another service.
      await tester.tap(find.byType(Checkbox).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('bulk_move_service_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Moved 1 transactions'), findsOneWidget);

      // Copy period into August 2026.
      await tester.tap(find.byKey(const Key('copy_period_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('copy_target_month_field')),
        '8',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Copied'), findsOneWidget);

      // Multi-select months filter (select 202607 and 202608 simultaneously).
      await tester.tap(find.byKey(const Key('ledger_months_filter_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, '202607'));
      await tester.tap(find.widgetWithText(FilterChip, '202608'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('months_apply_button')));
      await tester.pumpAndSettle();
      expect(find.text('2 months'), findsOneWidget);

      // Re-open, toggle year header, clear, and apply back to All Months.
      await tester.tap(find.byKey(const Key('ledger_months_filter_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2026'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('months_select_all_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('months_clear_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('months_apply_button')));
      await tester.pumpAndSettle();
      expect(find.text('All Months'), findsOneWidget);

      // Toggle tag FilterChips on Ledger tab (including Cash).
      await tester.tap(find.widgetWithText(FilterChip, 'Cash'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Tax'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Investment'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Discretionary'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Clear Filters'));
      await tester.pumpAndSettle();

      // Edit and delete a transaction via row action icons.
      await tester.ensureVisible(find.byIcon(Icons.edit_outlined).first);
      await tester.tap(find.byIcon(Icons.edit_outlined).first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('txn_description_field')),
        'Edited description',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Edited description'), findsWidgets);

      await tester.ensureVisible(find.byIcon(Icons.delete_outline).first);
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('supports NAB CSV import, quick rule creation, re-run, commit, and legacy Expenses.xlsx import', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final dao = db.incomeExpenseDao;
      await dao.ensureUnknownReferences();
      await dao.getOrCreateAccount(
        accountNumber: '083004-111111',
        accountName: 'Offset Account',
      );
      await dao.saveDropRule(
        transactionTypePattern: 'INTERNAL TRANSFER',
        categoryPattern: 'Transfers',
      );

      const nabCsv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
15 Jun 26,-65.00,083004-111111,,DEBIT CARD,LOCAL BAKERY,2500.00,Food,Local Bakery,15 Jun 26
14 Jun 26,-200.00,083004-111111,,INTERNAL TRANSFER,TO SAVINGS,2565.00,Transfers,,14 Jun 26
''';

      final fakeFiles = FakeIncomeExpenseFileGateway(
        nextCsvFiles: [
          PickedBinaryFile(
            name: 'nab_june.csv',
            bytes: Uint8List.fromList(utf8.encode(nabCsv)),
          ),
        ],
        nextXlsxFile: PickedBinaryFile(
          name: 'Expenses.xlsx',
          bytes: _minimalExpensesXlsx(),
        ),
      );

      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.incomeExpense,
          incomeExpenseFileGateway: fakeFiles,
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Import & Review tab.
      await tester.tap(find.text('Import & Review'));
      await tester.pumpAndSettle();

      // Import NAB CSV into suggested June 2026 period (verifying multi-file support & filenames).
      const nabCsv2 = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
16 Jun 26,-15.00,083004-111111,,DEBIT CARD,COFFEE CART,2485.00,Food,Coffee Cart,16 Jun 26
''';
      fakeFiles.nextCsvFiles = [
        PickedBinaryFile(
          name: 'nab_june_bank.csv',
          bytes: Uint8List.fromList(utf8.encode(nabCsv)),
        ),
        PickedBinaryFile(
          name: 'nab_june_card.csv',
          bytes: Uint8List.fromList(utf8.encode(nabCsv2)),
        ),
      ];
      await tester.tap(find.byKey(const Key('import_nab_csv_button')));
      await tester.pumpAndSettle();
      expect(find.text('LOCAL BAKERY'), findsOneWidget);
      expect(find.text('COFFEE CART'), findsOneWidget);
      expect(
        find.textContaining('2 CSV files (nab_june_bank.csv, nab_june_card.csv)'),
        findsWidgets,
      );

      // Filter to Dropped and verify contextual filter description.
      await tester.tap(find.textContaining('Dropped (1)'));
      await tester.pumpAndSettle();
      expect(find.text('TO SAVINGS'), findsOneWidget);
      expect(
        find.textContaining('matched by a Drop Rule'),
        findsOneWidget,
      );

      await tester.tap(find.textContaining('Unmapped (2)'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Create Rule').first);
      await tester.tap(find.text('Create Rule').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Re-ran processing rules cleanly on staged batch.'), findsOneWidget);

      // Commit period into finalised transactions (now guarded by confirmation dialog `TD-30`).
      await tester.ensureVisible(find.byKey(const Key('commit_period_button')));
      await tester.tap(find.byKey(const Key('commit_period_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_commit_button')));
      await tester.pumpAndSettle();
      expect(
        find.text('Committed 2 transactions and finalised period.'),
        findsOneWidget,
      );
      expect(
        find.textContaining('This period is finalised'),
        findsOneWidget,
      );
      // Re-Run Rules button is disabled on finalised periods (`TD-32`).
      expect(
        tester
            .widget<ButtonStyleButton>(find.byKey(const Key('rerun_period_button')))
            .onPressed,
        isNull,
      );

      // Import legacy Expenses.xlsx showing auto-split service notice.
      await tester.ensureVisible(
        find.byKey(const Key('import_expenses_xlsx_button')),
      );
      await tester.tap(find.byKey(const Key('import_expenses_xlsx_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('Auto-split services created'), findsWidgets);

      // Import legacy ref_data CSVs (including an unrecognised filename notice).
      fakeFiles.nextCsvFiles = [
        PickedBinaryFile(
          name: 'account_mapping.csv',
          bytes: Uint8List.fromList(
            utf8.encode('account_number,account_name\n083004-888888,Savings\n'),
          ),
        ),
        PickedBinaryFile(
          name: 'drop_transaction_mapping.csv',
          bytes: Uint8List.fromList(
            utf8.encode(
              'transaction_type,category,drop_transaction_flag\nSWEEP,Transfers,Y\n',
            ),
          ),
        ),
        PickedBinaryFile(
          name: 'random_notes.csv',
          bytes: Uint8List.fromList(utf8.encode('col\nval\n')),
        ),
      ];
      await tester.ensureVisible(
        find.byKey(const Key('import_ref_data_csv_button')),
      );
      await tester.tap(find.byKey(const Key('import_ref_data_csv_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('Imported 2 of 2 rows'), findsWidgets);
      expect(
        find.textContaining('Skipped unrecognised CSV(s): random_notes.csv'),
        findsWidgets,
      );

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('renders Summary & Tax reports, exports CSV/PDF/Excel, and manages Reference & Rules CRUD', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final dao = db.incomeExpenseDao;
      await dao.ensureUnknownReferences();
      final acct = await dao.getOrCreateAccount(
        accountNumber: '083004-111111',
        accountName: 'Offset Account',
      );
      final supp = await dao.getOrCreateSupplier('Tax Agent');
      final svcInvTax = await dao.getOrCreateService(
        name: 'Investment Interest',
        isInvestment: true,
        isTax: true,
      );
      final svcWorkTax = await dao.getOrCreateService(
        name: 'Accounting Fees',
        isTax: true,
      );
      await dao.saveTransaction(
        datePaid: DateTime(2026, 3, 10),
        accountId: acct.id,
        supplierId: supp.id,
        serviceId: svcWorkTax.id,
        description: 'Prior FY Q3 entry',
        amount: -120.00,
      );
      await dao.saveTransaction(
        datePaid: DateTime(2026, 7, 15),
        accountId: acct.id,
        supplierId: supp.id,
        serviceId: svcInvTax.id,
        amount: -600.00,
      );
      await dao.saveTransaction(
        datePaid: DateTime(2026, 7, 20),
        accountId: acct.id,
        supplierId: supp.id,
        serviceId: svcWorkTax.id,
        amount: -250.00,
      );

      final fakeFiles = FakeIncomeExpenseFileGateway();

      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.incomeExpense,
          incomeExpenseFileGateway: fakeFiles,
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Summaries & Tax tab: Month Summary defaults to Current Financial Year (202607 - 202706).
      await tester.tap(find.text('Summaries & Tax'));
      await tester.pumpAndSettle();
      expect(find.text('Investment Interest'), findsOneWidget);
      expect(find.text('202607'), findsWidgets);
      expect(find.text('202603'), findsNothing);

      // Toggle to Current Calendar Year (202601 - 202612) -> 202603 now appears!
      await tester.tap(find.text('Current Calendar Year'));
      await tester.pumpAndSettle();
      expect(find.text('202603'), findsWidgets);

      // Toggle back to Current Financial Year.
      await tester.tap(find.text('Current Financial Year'));
      await tester.pumpAndSettle();
      expect(find.text('202603'), findsNothing);

      // Change Month Start dropdown manually to 202603 -> 202603 reappears.
      await tester.tap(find.text('202607').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('202603').last);
      await tester.pumpAndSettle();
      expect(find.text('202603'), findsWidgets);

      // Toggle Cash FilterChip on Month Summary.
      await tester.tap(find.widgetWithText(FilterChip, 'Cash'));
      await tester.pumpAndSettle();
      expect(find.text('Investment Interest'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilterChip, 'Cash'));
      await tester.pumpAndSettle();

      // Cycle through FY Summary, Account Summary, and Tax Report.
      await tester.tap(find.text('Financial Year Summary'));
      await tester.pumpAndSettle();
      expect(find.text('30 June 2027'), findsOneWidget);

      await tester.tap(find.text('Account Summary'));
      await tester.pumpAndSettle();
      expect(find.text('Offset Account'), findsOneWidget);
      expect(find.byKey(const Key('month_summary_preset_toggle')), findsOneWidget);
      expect(find.text('202603'), findsWidgets);

      // Reset preset to Current Financial Year on Account Summary -> 202603 filtered out.
      await tester.tap(find.text('Current Calendar Year'));
      await tester.pumpAndSettle();
      expect(find.text('202603'), findsWidgets);
      await tester.tap(find.text('Current Financial Year'));
      await tester.pumpAndSettle();
      expect(find.text('202603'), findsNothing);

      await tester.tap(find.text('Tax Report'));
      await tester.pumpAndSettle();
      expect(find.text('Investment'), findsOneWidget);
      expect(find.text('Non-Investment'), findsOneWidget);

      // Export CSV, PDF, and Excel.
      await tester.tap(find.byKey(const Key('export_csv_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('export_pdf_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('export_excel_button')));
      await tester.pumpAndSettle();
      expect(fakeFiles.savedExports, hasLength(3));

      // Switch to Reference & Rules tab and exercise full Add/Edit/Delete CRUD.
      // Verify Cash defaults to true on Add Service, and can be toggled off cleanly.
      await tester.tap(find.text('Reference & Rules'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add_service_button')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<CheckboxListTile>(
              find.byKey(const Key('service_cash_checkbox')),
            )
            .value,
        isTrue,
      );
      await tester.enterText(
        find.byKey(const Key('service_name_field')),
        'Solar Maintenance',
      );
      await tester.tap(find.byKey(const Key('service_cash_checkbox')));
      await tester.tap(find.text('Investment').last);
      await tester.tap(find.text('Tax').last);
      await tester.tap(find.text('Discretionary').last);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Solar Maintenance'), findsOneWidget);
      final savedSolar = (await dao.getAllServices()).firstWhere(
        (s) => s.name == 'Solar Maintenance',
      );
      expect(savedSolar.isCash, isFalse);
      expect(savedSolar.isInvestment, isTrue);
      expect(savedSolar.isTax, isTrue);
      expect(savedSolar.isDiscretionary, isTrue);

      // Verify services referenced by transactions display their count and disable Delete.
      expect(find.text('2 transactions'), findsOneWidget);
      final accountingDeleteBtn = tester.widget<IconButton>(
        find.byKey(ValueKey('delete_service_${svcWorkTax.id}')),
      );
      expect(accountingDeleteBtn.onPressed, isNull);

      // Edit Solar Maintenance.
      await tester.tap(find.byIcon(Icons.edit_outlined).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // Accounts: Add, Edit, and flag/reopen as Closed (via dialog & quick toggle).
      await tester.tap(find.widgetWithText(ChoiceChip, 'Accounts'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add_account_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('account_number_field')),
        '083004-999999',
      );
      await tester.enterText(
        find.byKey(const Key('account_name_field')),
        'Holiday Saver',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Holiday Saver'), findsOneWidget);
      expect(find.text('Closed'), findsNothing);

      // Flag Holiday Saver as closed via Edit dialog.
      await tester.tap(find.byIcon(Icons.edit_outlined).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('account_closed_checkbox')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Closed'), findsOneWidget);

      // Reopen via quick row toggle, then close again via quick row toggle.
      await tester.tap(find.byIcon(Icons.unarchive_outlined).first);
      await tester.pumpAndSettle();
      expect(find.text('Closed'), findsNothing);
      await tester.tap(find.byIcon(Icons.archive_outlined).first);
      await tester.pumpAndSettle();
      expect(find.text('Closed'), findsOneWidget);

      // Suppliers: Add, Edit & Delete.
      await tester.tap(find.widgetWithText(ChoiceChip, 'Suppliers'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Supplier'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextFormField),
        ),
        'Hardware Co',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Hardware Co'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.edit_outlined).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      // Providers: Add & Delete.
      await tester.tap(find.widgetWithText(ChoiceChip, 'Providers'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Provider'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextFormField),
        ),
        'Streaming Plus',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Streaming Plus'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();

      // Drop Rules: Add, Edit (`TD-26`) & Delete.
      await tester.tap(find.widgetWithText(ChoiceChip, 'Drop Transaction Rules'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add_drop_rule_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('drop_rule_type_field')),
        'BANK NOTICE',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('BANK NOTICE'), findsOneWidget);

      // Edit the drop rule cleanly (`TD-26`).
      final dropRuleId = (await dao.getAllDropRules()).single.id;
      await tester.tap(find.byKey(ValueKey('edit_drop_rule_$dropRuleId')));
      await tester.pumpAndSettle();
      expect(find.text('Edit Drop Rule'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('drop_rule_type_field')),
        'BANK FEE NOTICE',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('BANK FEE NOTICE'), findsOneWidget);

      await tester.tap(find.byKey(ValueKey('delete_drop_rule_$dropRuleId')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();

      // Mapping Rules: Add, Edit & Delete.
      await tester.tap(
        find.widgetWithText(ChoiceChip, 'Transaction Mapping Rules'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('add_mapping_rule_button')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('mapping_details_field')),
        'BUNNINGS',
      );
      await tester.tap(find.byKey(const Key('mapping_rule_save_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('BUNNINGS'), findsOneWidget);

      // Edit the created mapping rule (update details pattern, priority & active flag).
      final createdRules = await dao.getAllMappingRules();
      expect(createdRules, hasLength(1));
      final createdRuleId = createdRules.single.id;
      await tester.tap(find.byKey(ValueKey('edit_mapping_rule_$createdRuleId')));
      await tester.pumpAndSettle();
      expect(find.text('Edit Mapping Rule'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('mapping_details_field')),
        'BUNNINGS WAREHOUSE',
      );
      await tester.enterText(
        find.byKey(const Key('mapping_priority_field')),
        '25',
      );
      await tester.ensureVisible(
        find.byKey(const Key('mapping_active_checkbox')),
      );
      await tester.tap(find.byKey(const Key('mapping_active_checkbox')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('mapping_rule_save_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('BUNNINGS WAREHOUSE'), findsOneWidget);
      expect(find.textContaining('P25'), findsOneWidget);
      expect(find.text('Inactive'), findsOneWidget);

      final editedRule = (await dao.getAllMappingRules()).single;
      expect(editedRule.id, createdRuleId);
      expect(editedRule.priority, 25);
      expect(editedRule.isActive, isFalse);

      await tester.tap(
        find.byKey(ValueKey('delete_mapping_rule_$createdRuleId')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();

      // Split Rules: seed one and verify render & delete.
      final mapRuleId = await dao.saveMappingRule(
        transactionDetailsPattern: 'SPLIT DEMO',
        supplierId: supp.id,
        serviceId: svcWorkTax.id,
      );
      await dao.saveSplitRuleWithLines(
        mappingRuleId: mapRuleId,
        matchAmount: -120.0,
        lines: [
          (
            serviceId: svcWorkTax.id,
            supplierIdOverride: null,
            descriptionOverride: 'Line A',
            manualReviewOverride: false,
            splitAmount: -120.0,
          ),
        ],
      );
      await tester.tap(
        find.widgetWithText(ChoiceChip, 'Transaction Split Rules'),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('#$mapRuleId'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();

      await disposeRetireMateTestApp(tester, db);
    });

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
          initialLocation: AppRoutes.incomeExpense,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Transactions'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('virtualises large transaction sets (300 rows) smoothly without building every row', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final dao = db.incomeExpenseDao;
      await dao.ensureUnknownReferences();
      final acct = await dao.getOrCreateAccount(
        accountNumber: '083004-555555',
        accountName: 'Offset',
      );
      final supp = await dao.getOrCreateSupplier('Market');
      final svc = await dao.getOrCreateService(name: 'Groceries');
      await db.transaction(() async {
        for (var i = 0; i < 300; i++) {
          await dao.saveTransaction(
            datePaid: DateTime(2026, 7, 1).subtract(Duration(days: i)),
            accountId: acct.id,
            supplierId: supp.id,
            serviceId: svc.id,
            description: 'Row item #$i',
            amount: -(10.0 + i),
          );
        }
      });

      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.incomeExpense,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Showing 300 of 300 transactions'), findsOneWidget);
      expect(find.byKey(const Key('virtualised_ledger_list')), findsOneWidget);
      // Confirm virtualisation: Row item #0 is visible, while Row item #299 is NOT built off-screen.
      expect(find.text('Row item #0'), findsOneWidget);
      expect(find.text('Row item #299'), findsNothing);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets(
      'Financial Year Summary defaults to latest 6 years and allows selecting one or more financial years',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acct = await dao.getOrCreateAccount(
          accountNumber: '083004-777777',
          accountName: 'Offset',
        );
        final supp = await dao.getOrCreateSupplier('Utilities');
        final svc = await dao.getOrCreateService(name: 'Electricity');

        // Seed 8 Australian Financial Years: FY2020..FY2027 (March of each year).
        for (var fyEnd = 2020; fyEnd <= 2027; fyEnd++) {
          await dao.saveTransaction(
            datePaid: DateTime(fyEnd, 3, 15),
            accountId: acct.id,
            supplierId: supp.id,
            serviceId: svc.id,
            amount: -100.0 * (fyEnd - 2019),
          );
        }

        tester.view.physicalSize = const Size(1400, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Summaries & Tax'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Financial Year Summary'));
        await tester.pumpAndSettle();

        // Defaults to latest 6 financial years (2022..2027), excluding 2020 and 2021.
        expect(find.text('6 financial years'), findsOneWidget);
        expect(find.text('30 June 2027'), findsOneWidget);
        expect(find.text('30 June 2022'), findsOneWidget);
        expect(find.text('30 June 2021'), findsNothing);
        expect(find.text('30 June 2020'), findsNothing);

        // Open dropdown, add 30 June 2020 and remove 30 June 2027.
        await tester.tap(find.byKey(const Key('fy_years_dropdown')));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const ValueKey('fy_option_2020')));
        await tester.tap(find.byKey(const ValueKey('fy_option_2020')));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const ValueKey('fy_option_2027')));
        await tester.tap(find.byKey(const ValueKey('fy_option_2027')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_done')));
        await tester.pumpAndSettle();

        expect(find.text('6 financial years'), findsOneWidget);
        expect(find.text('30 June 2020'), findsOneWidget);
        expect(find.text('30 June 2027'), findsNothing);

        // Select All -> all 8 years included; then Latest 6 -> reverts to latest 6.
        await tester.tap(find.byKey(const Key('fy_years_dropdown')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_select_all')));
        await tester.pumpAndSettle();
        expect(find.text('8 financial years'), findsOneWidget);

        await tester.tap(find.byKey(const Key('fy_dropdown_latest_six')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('fy_dropdown_done')));
        await tester.pumpAndSettle();

        expect(find.text('6 financial years'), findsOneWidget);
        expect(find.text('30 June 2027'), findsOneWidget);
        expect(find.text('30 June 2020'), findsNothing);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Summaries & Tax freeze Service/Account column, keep horizontal scrollbar in viewport, and scroll Tax Report horizontally',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acct = await dao.getOrCreateAccount(
          accountNumber: '083004-999999',
          accountName: 'Primary Offset Account',
        );
        final supp = await dao.getOrCreateSupplier('Vendor Pty Ltd');

        // Seed 25 services across all 12 months of FY2027 (202607..202706)
        // plus tax-tagged entries so both Pivot and Tax Report overflow horizontally.
        await db.transaction(() async {
          for (var s = 1; s <= 25; s++) {
            final svc = await dao.getOrCreateService(
              name: 'Service ${s.toString().padLeft(2, '0')}',
              isTax: s <= 2,
              isInvestment: s == 1,
            );
            for (var m = 0; m < 12; m++) {
              final year = m < 6 ? 2026 : 2027;
              final month = m < 6 ? 7 + m : m - 5;
              await dao.saveTransaction(
                datePaid: DateTime(year, month, 10),
                accountId: acct.id,
                supplierId: supp.id,
                serviceId: svc.id,
                description: 'Detailed description for service $s month $m',
                amount: -50.0 * s,
              );
            }
          }
        });

        tester.view.physicalSize = const Size(960, 760);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Summaries & Tax'));
        await tester.pumpAndSettle();

        // 1. Horizontal scrollbar is visible inside the 760px viewport without vertical scrolling.
        final hBarRect = tester.getRect(
          find.byKey(const Key('pivot_horizontal_scrollbar')),
        );
        expect(hBarRect.bottom, lessThanOrEqualTo(760));

        // 2. Service column stays frozen while months scroll horizontally.
        final serviceDxBefore = tester.getTopLeft(find.text('Service 01')).dx;
        final monthDxBefore = tester.getTopLeft(find.text('202607').last).dx;
        await tester.drag(
          find.byKey(const Key('pivot_horizontal_scroll')),
          const Offset(-350, 0),
        );
        await tester.pumpAndSettle();
        final serviceDxAfter = tester.getTopLeft(find.text('Service 01')).dx;
        final monthDxAfter = tester.getTopLeft(find.text('202607').last).dx;
        expect(serviceDxAfter, equals(serviceDxBefore));
        expect(monthDxAfter, lessThan(monthDxBefore));

        // Vertical scroll syncs left frozen column and right data list.
        await tester.scrollUntilVisible(
          find.text('Service 20'),
          200,
          scrollable: find.descendant(
            of: find.byKey(const Key('pivot_frozen_column_list')),
            matching: find.byType(Scrollable),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Service 20'), findsOneWidget);
        // Service 20 = 12 months * -$1,000.00 = -$12,000.00 (synced on right pane).
        expect(find.text('-\$1,000.00'), findsWidgets);

        // Account Summary also freezes Account column cleanly.
        await tester.tap(find.text('Account Summary'));
        await tester.pumpAndSettle();
        final acctDxBefore =
            tester.getTopLeft(find.text('Primary Offset Account')).dx;
        await tester.drag(
          find.byKey(const Key('pivot_horizontal_scroll')),
          const Offset(-350, 0),
        );
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Primary Offset Account')).dx,
          equals(acctDxBefore),
        );

        // 3. Tax Report has always-visible horizontal scrollbars and scrolls horizontally.
        await tester.tap(find.text('Tax Report'));
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('tax_investment_h_scrollbar')),
          findsOneWidget,
        );
        expect(
          find.byKey(const Key('tax_non_investment_h_scrollbar')),
          findsOneWidget,
        );
        final taxDateDxBefore = tester.getTopLeft(find.text('Date Applied').first).dx;
        await tester.drag(
          find.byKey(const Key('tax_investment_h_scroll')),
          const Offset(-300, 0),
        );
        await tester.pumpAndSettle();
        final taxDateDxAfter = tester.getTopLeft(find.text('Date Applied').first).dx;
        expect(taxDateDxAfter, lessThan(taxDateDxBefore));

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Ledger supports single-field column header sorting and multi-field ascending/descending sort dialog',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acct = await dao.getOrCreateAccount(
          accountNumber: '083004-424242',
          accountName: 'Offset Account',
        );
        final suppA = await dao.getOrCreateSupplier('Alpha Co');
        final suppB = await dao.getOrCreateSupplier('Beta Co');
        final svcA = await dao.getOrCreateService(name: 'Electricity');
        final svcB = await dao.getOrCreateService(name: 'Groceries');

        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 10),
          accountId: acct.id,
          supplierId: suppB.id,
          serviceId: svcB.id,
          description: 'Groceries big',
          amount: -300.00,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 12),
          accountId: acct.id,
          supplierId: suppA.id,
          serviceId: svcA.id,
          description: 'Power small',
          amount: -80.00,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 15),
          accountId: acct.id,
          supplierId: suppA.id,
          serviceId: svcB.id,
          description: 'Groceries small',
          amount: -45.00,
        );

        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        // Default: Date Applied descending -> Groceries small (15 Jul) is above Power small (12 Jul) above Groceries big (10 Jul).
        expect(
          tester.getTopLeft(find.text('Groceries small')).dy,
          lessThan(tester.getTopLeft(find.text('Power small')).dy),
        );

        // Click Amount header -> defaults to Amount descending (-45, -80, -300).
        await tester.tap(find.byKey(const ValueKey('ledger_sort_col_amount')));
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Groceries small')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries big')).dy),
        );

        // Click Amount header again -> toggles to Amount ascending (-300, -80, -45).
        await tester.tap(find.byKey(const ValueKey('ledger_sort_col_amount')));
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Groceries big')).dy,
          lessThan(tester.getTopLeft(find.text('Power small')).dy),
        );
        expect(
          tester.getTopLeft(find.text('Power small')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries small')).dy),
        );

        // Open Sort dialog -> build 2-level sort: Service Ascending, then Amount Ascending.
        await tester.tap(find.byKey(const Key('ledger_sort_button')));
        await tester.pumpAndSettle();

        // Change level 0 from Amount to Service.
        await tester.tap(find.byKey(const ValueKey('sort_level_field_0')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Service').last);
        await tester.pumpAndSettle();

        // Add level 1 (defaults to Date Applied descending) -> change to Amount, toggle to Ascending.
        await tester.tap(find.byKey(const Key('sort_add_level_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sort_level_field_1')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Amount').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sort_level_dir_1')));
        await tester.pumpAndSettle();

        // Exercise reorder down/up cleanly before applying.
        await tester.tap(find.byKey(const ValueKey('sort_level_down_0')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sort_level_up_1')));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const Key('sort_apply_button')));
        await tester.pumpAndSettle();

        // Button now reflects 2 active sort fields.
        expect(find.text('Sort (2)'), findsOneWidget);

        // Expected order: Electricity (-80), then Groceries (-300 before -45).
        expect(
          tester.getTopLeft(find.text('Power small')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries big')).dy),
        );
        expect(
          tester.getTopLeft(find.text('Groceries big')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries small')).dy),
        );

        // Clicking Amount header while multi-sort is active toggles Amount in-place (preserving 2-level sort!).
        await tester.tap(find.byKey(const ValueKey('ledger_sort_col_amount')));
        await tester.pumpAndSettle();
        expect(find.text('Sort (2)'), findsOneWidget);
        expect(
          tester.getTopLeft(find.text('Power small')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries small')).dy),
        );
        expect(
          tester.getTopLeft(find.text('Groceries small')).dy,
          lessThan(tester.getTopLeft(find.text('Groceries big')).dy),
        );

        // Open Sort dialog and Reset back to default.
        await tester.tap(find.byKey(const Key('ledger_sort_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('sort_reset_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('sort_apply_button')));
        await tester.pumpAndSettle();
        expect(find.text('Sort'), findsOneWidget);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Reference & Rules shows transaction counts, disables delete when in use, and merges Services, Accounts, Suppliers, and Providers',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acctKeep = await dao.getOrCreateAccount(
          accountNumber: '083004-111',
          accountName: 'Alpha Offset',
        );
        final acctMerge = await dao.getOrCreateAccount(
          accountNumber: '083004-222',
          accountName: 'Beta Offset',
        );
        final supKeep = await dao.getOrCreateSupplier('Alpha Store');
        final supMerge = await dao.getOrCreateSupplier('Beta Store');
        final provKeep = await dao.getOrCreateProvider('Alpha Provider');
        final provMerge = await dao.getOrCreateProvider('Beta Provider');
        final svcKeep = await dao.getOrCreateService(name: 'Alpha Service');
        final svcMerge = await dao.getOrCreateService(name: 'Beta Service');

        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 10),
          accountId: acctKeep.id,
          supplierId: supKeep.id,
          providerId: provKeep.id,
          serviceId: svcKeep.id,
          description: 'Keep txn',
          amount: -50.0,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 12),
          accountId: acctMerge.id,
          supplierId: supMerge.id,
          providerId: provMerge.id,
          serviceId: svcMerge.id,
          description: 'Merge txn',
          amount: -75.0,
        );

        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Reference & Rules'));
        await tester.pumpAndSettle();

        // 1. Services: counts shown, delete disabled when 1 transaction, merge Beta -> Alpha.
        expect(find.text('1 transaction'), findsWidgets);
        expect(
          tester
              .widget<IconButton>(
                find.byKey(ValueKey('delete_service_${svcMerge.id}')),
              )
              .onPressed,
          isNull,
        );
        await tester.tap(find.byKey(const Key('merge_services_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('merge_source_${svcMerge.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_merge_button')));
        await tester.pumpAndSettle();
        expect(find.text('Beta Service'), findsNothing);
        expect(find.text('2 transactions'), findsOneWidget);

        // 2. Accounts: counts shown, delete disabled, merge Beta Offset -> Alpha Offset.
        await tester.tap(find.widgetWithText(ChoiceChip, 'Accounts'));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<IconButton>(
                find.byKey(ValueKey('delete_account_${acctMerge.id}')),
              )
              .onPressed,
          isNull,
        );
        await tester.tap(find.byKey(const Key('merge_accounts_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('merge_source_${acctMerge.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_merge_button')));
        await tester.pumpAndSettle();
        expect(find.text('Beta Offset'), findsNothing);
        expect(find.textContaining('2 transactions'), findsOneWidget);

        // 3. Suppliers: merge Beta Store -> Alpha Store.
        await tester.tap(find.widgetWithText(ChoiceChip, 'Suppliers'));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<IconButton>(
                find.byKey(ValueKey('delete_suppliers_${supMerge.id}')),
              )
              .onPressed,
          isNull,
        );
        await tester.tap(find.byKey(const Key('merge_suppliers_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('merge_source_${supMerge.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_merge_button')));
        await tester.pumpAndSettle();
        expect(find.text('Beta Store'), findsNothing);
        expect(find.text('2 transactions'), findsOneWidget);

        // 4. Providers: delete disabled while linked, merge Beta Provider -> Alpha Provider.
        await tester.tap(find.widgetWithText(ChoiceChip, 'Providers'));
        await tester.pumpAndSettle();
        expect(
          tester
              .widget<IconButton>(
                find.byKey(ValueKey('delete_providers_${provMerge.id}')),
              )
              .onPressed,
          isNull,
        );
        await tester.tap(find.byKey(const Key('merge_providers_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(ValueKey('merge_source_${provMerge.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_merge_button')));
        await tester.pumpAndSettle();
        expect(find.text('Beta Provider'), findsNothing);
        expect(find.text('2 transactions'), findsOneWidget);

        // Verify transactions reflect the merged target records on the Transactions tab.
        await tester.tap(find.text('Transactions'));
        await tester.pumpAndSettle();
        expect(find.text('Alpha Service'), findsNWidgets(2));
        expect(find.text('Alpha Offset'), findsNWidgets(2));
        expect(find.text('Alpha Store'), findsNWidgets(2));
        expect(find.text('Beta Service'), findsNothing);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Reference & Rules Transaction Split Rules supports adding, editing, reordering lines, and deleting split rules',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final sup = await dao.getOrCreateSupplier('Telstra');
        final svcNet = await dao.getOrCreateService(name: 'Internet');
        final svcMob = await dao.getOrCreateService(name: 'Mobile Phone');
        final mapRuleId = await dao.saveMappingRule(
          supplierId: sup.id,
          serviceId: svcNet.id,
          transactionDetailsPattern: 'TELSTRA',
        );

        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Reference & Rules'));
        await tester.pumpAndSettle();
        await tester.tap(
          find.widgetWithText(ChoiceChip, 'Transaction Split Rules'),
        );
        await tester.pumpAndSettle();

        // Add a new 2-line split rule (-120.00 -> -80.00 Internet + -40.00 Mobile Phone).
        await tester.tap(find.byKey(const Key('add_split_rule_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('split_match_amount_field')),
          '-120.00',
        );
        await tester.pumpAndSettle();

        // Configure Line 1 -> Internet, -80.00.
        await tester.tap(find.byKey(const ValueKey('split_line_service_0')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Internet').last);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('split_line_amount_0')),
          '-80.00',
        );
        await tester.enterText(
          find.byKey(const ValueKey('split_line_desc_0')),
          'Home NBN',
        );

        // Configure Line 2 -> Mobile Phone, -40.00.
        await tester.ensureVisible(
          find.byKey(const ValueKey('split_line_service_1')),
        );
        await tester.tap(find.byKey(const ValueKey('split_line_service_1')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Mobile Phone').last);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('split_line_amount_1')),
          '-40.00',
        );
        await tester.pumpAndSettle();
        expect(find.text('Lines total: -\$120.00'), findsOneWidget);

        await tester.tap(find.byKey(const Key('split_rule_save_button')));
        await tester.pumpAndSettle();

        expect(find.textContaining('Telstra -> Internet'), findsOneWidget);
        expect(find.textContaining('-\$120.00'), findsOneWidget);
        expect(find.textContaining('Mobile Phone -\$40.00'), findsOneWidget);

        // Edit the created split rule: update match amount to -150.00, add a 3rd line, reorder & save.
        final savedRules = await dao.getAllSplitRulesWithLines();
        expect(savedRules, hasLength(1));
        expect(savedRules.single.rule.mappingRuleId, mapRuleId);
        expect(savedRules.single.lines[1].serviceId, svcMob.id);
        final ruleId = savedRules.single.rule.id;

        await tester.tap(find.byKey(ValueKey('edit_split_rule_$ruleId')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('split_match_amount_field')),
          '-150.00',
        );
        await tester.pumpAndSettle();

        // Add a 3rd line -> auto-populates remaining -30.00!
        await tester.ensureVisible(
          find.byKey(const Key('split_add_line_button')),
        );
        await tester.tap(find.byKey(const Key('split_add_line_button')));
        await tester.pumpAndSettle();
        expect(find.text('Lines total: -\$150.00'), findsOneWidget);

        // Reorder and save.
        await tester.ensureVisible(find.byKey(const ValueKey('split_line_up_2')));
        await tester.tap(find.byKey(const ValueKey('split_line_up_2')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('split_rule_save_button')));
        await tester.pumpAndSettle();

        expect(find.textContaining('-\$150.00'), findsOneWidget);
        final updatedRules = await dao.getAllSplitRulesWithLines();
        expect(updatedRules.single.lines, hasLength(3));

        // Delete the split rule (confirmed via dialog `TD-33`).
        await tester.tap(find.byKey(ValueKey('delete_split_rule_$ruleId')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_destructive_button')));
        await tester.pumpAndSettle();
        expect(await dao.getAllSplitRulesWithLines(), isEmpty);

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Tax Report shows Investment / Non-Investment titles, filters by selectable service summary chips, and supports single & multi-field sorting',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acct = await dao.getOrCreateAccount(
          accountNumber: '083004-505050',
          accountName: 'Everyday Offset',
        );
        final supA = await dao.getOrCreateSupplier('Alpha Advisory');
        final supB = await dao.getOrCreateSupplier('Beta Registry');
        final svcDiv = await dao.getOrCreateService(
          name: 'ASX Dividends',
          isInvestment: true,
          isTax: true,
        );
        final svcInt = await dao.getOrCreateService(
          name: 'Margin Interest',
          isInvestment: true,
          isTax: true,
        );
        final svcAcc = await dao.getOrCreateService(
          name: 'Accounting Fees',
          isTax: true,
        );
        final svcSal = await dao.getOrCreateService(
          name: 'Salary & Wages',
          isTax: true,
        );

        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 10),
          accountId: acct.id,
          supplierId: supB.id,
          serviceId: svcDiv.id,
          description: 'Interim dividend',
          amount: 1200.00,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 18),
          accountId: acct.id,
          supplierId: supA.id,
          serviceId: svcInt.id,
          description: 'Margin loan interest',
          amount: -400.00,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 12),
          accountId: acct.id,
          supplierId: supA.id,
          serviceId: svcAcc.id,
          description: 'FY26 tax prep',
          amount: -350.00,
        );
        await dao.saveTransaction(
          datePaid: DateTime(2026, 7, 15),
          accountId: acct.id,
          supplierId: supB.id,
          serviceId: svcSal.id,
          description: 'Fortnightly pay',
          amount: 4200.00,
        );

        tester.view.physicalSize = const Size(1400, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Summaries & Tax'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tax Report'));
        await tester.pumpAndSettle();

        // 1. Clean section titles.
        expect(find.text('Investment'), findsOneWidget);
        expect(find.text('Non-Investment'), findsOneWidget);
        expect(find.text('Investment Tax-Tagged Services'), findsNothing);
        expect(find.text('Non-Investment Tax-Tagged Services'), findsNothing);

        // Both investment rows visible initially.
        expect(find.text('Interim dividend'), findsOneWidget);
        expect(find.text('Margin loan interest'), findsOneWidget);

        // 2. Tap ASX Dividends summary chip -> filters Investment rows to just ASX Dividends
        //    and displays filtered subtotal alongside full section total (`TD-46`).
        await tester.tap(
          find.byKey(ValueKey('tax_investment_service_${svcDiv.id}')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Interim dividend'), findsOneWidget);
        expect(find.text('Margin loan interest'), findsNothing);
        expect(find.textContaining('Filtered:'), findsOneWidget);

        // Tap again to clear filter -> both Investment rows reappear.
        await tester.tap(
          find.byKey(ValueKey('tax_investment_service_${svcDiv.id}')),
        );
        await tester.pumpAndSettle();
        expect(find.text('Interim dividend'), findsOneWidget);
        expect(find.text('Margin loan interest'), findsOneWidget);

        // 3. Column header click sorting (Supplier ascending: Alpha Advisory before Beta Registry).
        await tester.tap(
          find.byKey(const ValueKey('tax_investment_sort_col_supplier')),
        );
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Margin loan interest')).dy,
          lessThan(tester.getTopLeft(find.text('Interim dividend')).dy),
        );

        // Click Supplier header again -> descending (Beta Registry before Alpha Advisory).
        await tester.tap(
          find.byKey(const ValueKey('tax_investment_sort_col_supplier')),
        );
        await tester.pumpAndSettle();
        expect(
          tester.getTopLeft(find.text('Interim dividend')).dy,
          lessThan(tester.getTopLeft(find.text('Margin loan interest')).dy),
        );

        // Multi-field Sort dialog: change level 0 from Supplier Desc -> Service Asc, add level 1.
        await tester.tap(find.byKey(const Key('tax_sort_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sort_level_field_0')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Service').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('sort_level_dir_0')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('sort_add_level_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('sort_apply_button')));
        await tester.pumpAndSettle();
        expect(find.text('Sort (2)'), findsOneWidget);

        // Non-Investment: Accounting Fees sorts before Salary & Wages (ascending by Service).
        expect(
          tester.getTopLeft(find.text('FY26 tax prep')).dy,
          lessThan(tester.getTopLeft(find.text('Fortnightly pay')).dy),
        );

        await disposeRetireMateTestApp(tester, db);
      },
    );

    testWidgets(
      'Pass 2 UX: staged row inline edit, EOM balance strip, discard staged period, duplicate reference guard, and reference search/closed filter',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final dao = db.incomeExpenseDao;
        await dao.ensureUnknownReferences();
        final acct = await dao.getOrCreateAccount(
          accountNumber: '083004-111111',
          accountName: 'Offset Account',
        );
        await dao.saveAccount(
          accountNumber: '083004-222222',
          accountName: 'Archived Saver',
          isActive: false,
        );
        await dao.getOrCreateService(name: 'Groceries');

        const nabCsv = '''
Date,Amount,Account Number,,Transaction Type,Transaction Details,Balance,Category,Merchant Name,Processed On
15 Jun 26,-65.00,083004-111111,,DEBIT CARD,LOCAL BAKERY,2500.00,Food,Local Bakery,15 Jun 26
''';
        final fakeFiles = FakeIncomeExpenseFileGateway(
          nextCsvFiles: [
            PickedBinaryFile(
              name: 'nab_june.csv',
              bytes: Uint8List.fromList(utf8.encode(nabCsv)),
            ),
          ],
        );

        tester.view.physicalSize = const Size(1280, 960);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(
          buildRetireMateTestApp(
            db: db,
            initialLocation: AppRoutes.incomeExpense,
            incomeExpenseFileGateway: fakeFiles,
          ),
        );
        await tester.pumpAndSettle();

        // 1. Import & Review: exercise AuDatePickerField calendar picker (`TD-44`/`TD-45`),
        //    stage NAB CSV, inspect EOM balance strip, edit staged row inline (`TD-31`),
        //    and discard uncommitted period (`TD-30`).
        await tester.tap(find.text('Import & Review'));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.calendar_today_outlined).first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('import_nab_csv_button')));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('staged_eom_balances_strip')), findsOneWidget);
        expect(find.textContaining('Offset Account'), findsWidgets);

        final stagedRows = await dao.getStagedTransactions(
          (await dao.getAllProcessingPeriods()).single.id,
        );
        final editKey = ValueKey('edit_staged_${stagedRows.single.id}');
        await tester.ensureVisible(find.byKey(editKey));
        await tester.tap(find.byKey(editKey));
        await tester.pumpAndSettle();
        expect(find.text('Edit Staged Transaction'), findsOneWidget);
        await tester.enterText(
          find.byKey(const Key('staged_desc_field')),
          'Sourdough loaf',
        );
        await tester.tap(find.byKey(const Key('staged_edit_save_button')));
        await tester.pumpAndSettle();
        expect(find.text('Sourdough loaf'), findsOneWidget);

        await tester.ensureVisible(find.byKey(const Key('discard_period_button')));
        await tester.tap(find.byKey(const Key('discard_period_button')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('confirm_destructive_button')));
        await tester.pumpAndSettle();
        expect(find.text('Discarded staged period.'), findsOneWidget);
        expect(await dao.getAllProcessingPeriods(), isEmpty);

        // 2. Reference & Rules: duplicate service name inline error (`TD-25`),
        //    search & closed-account filter (`TD-36`, `TD-47`).
        await tester.tap(find.text('Reference & Rules'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('add_service_button')));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('service_name_field')),
          'Groceries',
        );
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(
          find.text('An entry with this value already exists.'),
          findsOneWidget,
        );
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Filter Services list via search bar.
        await tester.enterText(
          find.byKey(const Key('ref_services_search')),
          'Grocer',
        );
        await tester.pumpAndSettle();
        expect(find.text('Groceries'), findsOneWidget);

        // Accounts: closed accounts hidden when Show closed accounts is untoggled (`TD-47`).
        await tester.tap(find.widgetWithText(ChoiceChip, 'Accounts'));
        await tester.pumpAndSettle();
        expect(find.text('Archived Saver'), findsOneWidget);
        await tester.tap(find.byKey(const Key('ref_show_closed_accounts_chip')));
        await tester.pumpAndSettle();
        expect(find.text('Archived Saver'), findsNothing);
        expect(find.text(acct.accountName), findsOneWidget);

        await disposeRetireMateTestApp(tester, db);
      },
    );
  });
}
