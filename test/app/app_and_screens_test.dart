import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/widgets/help_info_button.dart';
import 'package:retiremate/l10n/generated/app_localizations.dart';

import '../helpers/test_app_harness.dart';

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('Adaptive Shell & Navigation', () {
    testWidgets('renders bottom NavigationBar on Compact phone viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildRetireMateTestApp(db: db));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('Retirement Overview'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Time'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Percentiles & Curve'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Money'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Superannuation Tracker'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('renders compact NavigationRail on Medium tablet viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildRetireMateTestApp(db: db));
      await tester.pumpAndSettle();

      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isFalse);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('renders extended NavigationRail and interactive horizon chip on desktop', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.upsertPrimaryHousehold(
        name: 'Alex Household',
        householdType: HouseholdType.single,
        stateTerritory: 'VIC',
      );

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildRetireMateTestApp(db: db));
      await tester.pumpAndSettle();

      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isTrue);
      expect(find.text('RetireMate'), findsOneWidget);

      // Renders live Current Financial Year Cash Flow card (`TD-41`).
      expect(find.byKey(const Key('dashboard_cash_flow_card')), findsOneWidget);
      expect(find.textContaining('No transactions recorded'), findsOneWidget);

      // Tapping Planning Horizon ActionChip navigates to Time screen.
      final horizonChip = find.byKey(const Key('dashboard_horizon_chip'));
      expect(horizonChip, findsOneWidget);
      await tester.tap(horizonChip);
      await tester.pumpAndSettle();
      expect(find.text('Percentiles & Curve'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });
  });

  group('Contextual Help & Glossary', () {
    testWidgets('opens contextual help dialog and launches authoritative links', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final launched = <String>[];

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, launchedUrls: launched),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HelpInfoButton).first);
      await tester.pumpAndSettle();

      expect(find.byType(HelpArticleDialog), findsOneWidget);
      expect(find.text('Authoritative Australian Sources'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.open_in_new).first);
      await tester.pumpAndSettle();
      expect(launched, isNotEmpty);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(HelpArticleDialog), findsNothing);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('handles failed link launch and missing help article gracefully', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.glossary,
          launcherSucceeds: false,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('glossary_result_count')), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Franking');
      await tester.pumpAndSettle();
      expect(
        find.text('Franking Credits (Dividend Imputation)'),
        findsOneWidget,
      );
      expect(find.textContaining('Showing 1 of '), findsOneWidget);

      await tester.tap(find.byType(ActionChip).first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not open external link'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.clear));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilterChip, 'Age Pension'));
      await tester.pumpAndSettle();
      expect(
        find.text('Age Pension Assets Test, Income Test & Deeming'),
        findsOneWidget,
      );

      await tester.enterText(find.byType(TextField), 'zzzz_nonexistent');
      await tester.pumpAndSettle();
      expect(
        find.text('No glossary entries match your search.'),
        findsOneWidget,
      );

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('shows fallback message when help article is null', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(
            locale: Locale('en', 'AU'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: HelpArticleDialog(article: null)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('No help article is registered for this topic yet.'),
        findsOneWidget,
      );
      await disposeRetireMateTestApp(tester, db);
    });
  });

  group('Settings — Profile, Members, Theme, Backup/Restore & Links', () {
    testWidgets('saves profile, adds/edits/deletes member, toggles theme, exports & restores file backup, and handles link errors', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final fakeGateway = FakeBackupFileGateway();

      tester.view.physicalSize = const Size(1280, 1080);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(
          db: db,
          initialLocation: AppRoutes.settings,
          backupGateway: fakeGateway,
          launcherSucceeds: false,
        ),
      );
      await tester.pumpAndSettle();

      // Trigger required validation first.
      await tester.tap(find.text('Save Profile'));
      await tester.pumpAndSettle();
      expect(find.text('This field is required.'), findsOneWidget);

      // Enter household name and save.
      await tester.enterText(
        find.byKey(const Key('settings_profile_name_field')),
        'Alex & Jordan',
      );
      await tester.tap(find.text('Save Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Household profile saved.'), findsOneWidget);

      // Add a member with invalid date first, then valid date.
      await tester.tap(find.text('Add Member'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('member_name_field')), 'Alex');
      await tester.enterText(
        find.byKey(const Key('member_dob_field')),
        'bad-date',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid date in dd/MM/yyyy format.'),
        findsOneWidget,
      );

      // Open and cancel DOB calendar picker to verify picker integration.
      await tester.tap(find.byKey(const Key('member_dob_picker_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('member_dob_field')),
        '14/03/1964',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Alex'), findsOneWidget);
      expect(find.textContaining('14/03/1964'), findsOneWidget);

      // Edit existing member in place.
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Edit Member'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('member_name_field')),
        'Alex Smith',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Member updated.'), findsOneWidget);
      expect(find.text('Alex Smith'), findsOneWidget);

      // Switch ThemeMode to Dark and verify persistence.
      await tester.ensureVisible(
        find.byKey(const Key('settings_theme_selector')),
      );
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(await db.getSetting('app_theme_mode'), 'dark');

      // Export JSON snapshot through BackupFileGateway & verify last backup timestamp (`TD-48`).
      expect(find.byKey(const Key('settings_local_data_summary')), findsOneWidget);
      expect(find.text('No JSON backup exported yet.'), findsOneWidget);
      await tester.ensureVisible(find.text('Export JSON Snapshot'));
      await tester.tap(find.text('Export JSON Snapshot'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Exported backup snapshot'), findsOneWidget);
      expect(
        find.text('Last backup exported: 01/07/2026'),
        findsOneWidget,
      );
      expect(
        fakeGateway.lastSavedFileName,
        'retiremate_backup_20260701.json',
      );

      // Modify profile name locally, then restore exported backup and verify
      // the form refreshes immediately back to 'Alex & Jordan' (TD-04).
      await tester.ensureVisible(
        find.byKey(const Key('settings_profile_name_field')),
      );
      await tester.enterText(
        find.byKey(const Key('settings_profile_name_field')),
        'Temporary Unsaved Change',
      );
      await tester.tap(find.text('Save Profile'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Validate & Restore JSON'));
      await tester.tap(find.text('Validate & Restore JSON'));
      await tester.pumpAndSettle();
      expect(find.text('Backup snapshot restored cleanly.'), findsOneWidget);

      final nameField = tester.widget<TextFormField>(
        find.byKey(const Key('settings_profile_name_field')),
      );
      expect(nameField.controller?.text, 'Alex & Jordan');

      // Test cancelled export & cancelled restore feedback.
      fakeGateway
        ..saveResult = false
        ..pickCancelled = true;
      await tester.tap(find.text('Export JSON Snapshot'));
      await tester.pumpAndSettle();
      expect(find.text('Backup export cancelled.'), findsOneWidget);

      await tester.tap(find.text('Validate & Restore JSON'));
      await tester.pumpAndSettle();
      expect(find.text('Backup restore cancelled.'), findsOneWidget);

      // Test regulatory schedule external link failure snackbar (TD-11).
      await tester.ensureVisible(find.byIcon(Icons.open_in_new).first);
      await tester.tap(find.byIcon(Icons.open_in_new).first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not open external link'), findsOneWidget);

      // Delete member (now guarded by confirmation dialog `TD-33`).
      await tester.ensureVisible(find.byIcon(Icons.delete_outline));
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();
      expect(find.text('No household members added yet.'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });
  });
}
