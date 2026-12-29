import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/app.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/help/bundled_help_content_provider.dart';
import 'package:retiremate/core/help/external_link_launcher.dart';
import 'package:retiremate/core/help/help_providers.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/rates/bundled_regulatory_rates_provider.dart';
import 'package:retiremate/core/rates/regulatory_rates_providers.dart';
import 'package:retiremate/core/widgets/help_info_button.dart';
import 'package:retiremate/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class _FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) {
    final bytes = File(key).readAsBytesSync();
    return Future<ByteData>.value(ByteData.sublistView(bytes));
  }
}

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  Widget buildTestApp({
    required AppDatabase db,
    String initialLocation = AppRoutes.dashboard,
    bool launcherSucceeds = true,
    List<String>? launchedUrls,
  }) {
    final bundle = _FileAssetBundle();
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        regulatoryRatesProvider.overrideWithValue(
          BundledRegulatoryRatesProvider(bundle: bundle),
        ),
        helpContentProvider.overrideWithValue(
          BundledHelpContentProvider(bundle: bundle),
        ),
        externalLinkLauncherProvider.overrideWithValue(
          ExternalLinkLauncher(
            launcher: (uri, {mode = LaunchMode.platformDefault}) async {
              launchedUrls?.add(uri.toString());
              return launcherSucceeds;
            },
          ),
        ),
      ],
      child: RetireMateApp(initialLocation: initialLocation),
    );
  }

  Future<void> disposeTestApp(WidgetTester tester, AppDatabase db) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
    await db.close();
    await tester.pump(Duration.zero);
  }

  group('Adaptive Shell & Navigation', () {
    testWidgets('renders bottom NavigationBar on Compact phone viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildTestApp(db: db));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('Retirement Overview'), findsOneWidget);

      // Navigate across tabs on phone.
      await tester.tap(find.text('Time'));
      await tester.pumpAndSettle();
      expect(find.text('Time Module'), findsWidgets);

      await tester.tap(find.text('Money'));
      await tester.pumpAndSettle();
      expect(find.text('Superannuation Tracker'), findsOneWidget);

      await disposeTestApp(tester, db);
    });

    testWidgets('renders compact NavigationRail on Medium tablet viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildTestApp(db: db));
      await tester.pumpAndSettle();

      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isFalse);

      await disposeTestApp(tester, db);
    });

    testWidgets('renders extended NavigationRail on Expanded desktop viewport', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildTestApp(db: db));
      await tester.pumpAndSettle();

      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isTrue);
      expect(find.text('RetireMate'), findsOneWidget);

      await disposeTestApp(tester, db);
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
        buildTestApp(db: db, launchedUrls: launched),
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

      await disposeTestApp(tester, db);
    });

    testWidgets('handles failed link launch and missing help article gracefully', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildTestApp(
          db: db,
          initialLocation: AppRoutes.glossary,
          launcherSucceeds: false,
        ),
      );
      await tester.pumpAndSettle();

      // Search & clear in Glossary.
      await tester.enterText(find.byType(TextField), 'Franking');
      await tester.pumpAndSettle();
      expect(
        find.text('Franking Credits (Dividend Imputation)'),
        findsOneWidget,
      );

      // Tap external link chip -> failure snackbar.
      await tester.tap(find.byType(ActionChip).first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not open external link'), findsOneWidget);

      // Clear search and test category chip + no results.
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

      await disposeTestApp(tester, db);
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
      await disposeTestApp(tester, db);
    });
  });

  group('Settings — Profile, Members & Backup/Restore', () {
    testWidgets('saves household profile, adds/deletes member, exports & restores backup', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildTestApp(db: db, initialLocation: AppRoutes.settings),
      );
      await tester.pumpAndSettle();

      // Trigger required validation first.
      await tester.tap(find.text('Save Profile'));
      await tester.pumpAndSettle();
      expect(find.text('This field is required.'), findsOneWidget);

      // Enter household name and save.
      await tester.enterText(find.byType(TextFormField).first, 'Alex & Jordan');
      await tester.tap(find.text('Save Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Household profile saved.'), findsOneWidget);

      // Add a member with invalid date first, then valid date.
      await tester.tap(find.text('Add Member'));
      await tester.pumpAndSettle();

      final dialogFields = find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextFormField),
      );
      await tester.enterText(dialogFields.at(0), 'Alex');
      await tester.enterText(dialogFields.at(1), 'bad-date');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid date in dd/MM/yyyy format.'),
        findsOneWidget,
      );

      await tester.enterText(dialogFields.at(1), '14/03/1964');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Alex'), findsOneWidget);
      expect(find.textContaining('14/03/1964'), findsOneWidget);

      // Export and restore JSON snapshot.
      await tester.ensureVisible(find.text('Export JSON Snapshot'));
      await tester.tap(find.text('Export JSON Snapshot'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Exported backup snapshot'), findsOneWidget);

      await tester.tap(find.text('Validate & Restore JSON'));
      await tester.pumpAndSettle();
      expect(find.text('Backup snapshot restored cleanly.'), findsOneWidget);

      // Delete member.
      await tester.ensureVisible(find.byIcon(Icons.delete_outline));
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      expect(find.text('No household members added yet.'), findsOneWidget);

      await disposeTestApp(tester, db);
    });
  });
}
