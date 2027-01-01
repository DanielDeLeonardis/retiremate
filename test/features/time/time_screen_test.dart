import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/help/bundled_help_content_provider.dart';
import 'package:retiremate/core/navigation/app_router.dart';
import 'package:retiremate/core/widgets/help_info_button.dart';
import 'package:retiremate/features/time/domain/longevity_factors.dart';
import 'package:retiremate/features/time/presentation/survival_curve_chart.dart';
import 'package:retiremate/features/time/presentation/time_l10n_helpers.dart';
import 'package:retiremate/l10n/generated/app_localizations_en.dart';

import '../../helpers/test_app_harness.dart';
import '../../helpers/test_asset_bundle.dart';

void main() {
  setUpAll(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    await initializeDateFormatting('en_AU');
  });

  group('TimeScreen Widget Tests', () {
    testWidgets('renders percentiles table, survival curve, couple toggle & custom horizon validation on desktop', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, initialLocation: AppRoutes.time),
      );
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Time'), findsOneWidget);
      expect(find.byType(SurvivalCurveChart), findsOneWidget);
      expect(find.text('Life Expectancy Percentile Table'), findsOneWidget);
      expect(find.text('90th'), findsWidgets);
      expect(find.text('Age (years)'), findsOneWidget);
      expect(find.text('Chance of Surviving (%)'), findsOneWidget);

      // Toggle Couple mode and verify Joint Survivor column appears.
      await tester.tap(find.text('Couple'));
      await tester.pumpAndSettle();
      expect(find.text('Joint Horizon'), findsOneWidget);
      expect(find.text('Couple Joint Survivor'), findsOneWidget);

      // Verify inline validation on invalid custom target age (TD-18).
      await tester.enterText(
        find.byKey(const Key('custom_horizon_age_field')),
        '40',
      );
      await tester.tap(find.text('Apply Custom'));
      await tester.pumpAndSettle();
      expect(find.text('Enter an age between 63 and 115.'), findsOneWidget);

      // Select 95th percentile chip and then apply/clear valid custom target age.
      await tester.tap(find.widgetWithText(ChoiceChip, '95th'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('custom_horizon_age_field')),
        '112.0',
      );
      await tester.tap(find.text('Apply Custom'));
      await tester.pumpAndSettle();
      expect(find.text('Custom target age'), findsOneWidget);

      // Verify SurvivalCurveChart touch tooltip callbacks directly for both single and couple series (`TD-49`).
      final lineChart = tester.widget<LineChart>(find.byType(LineChart));
      final tooltipData = lineChart.data.lineTouchData.touchTooltipData;
      final bar0 = lineChart.data.lineBarsData[0];
      final bar1 = lineChart.data.lineBarsData[1];
      final touched = [
        LineBarSpot(bar0, 0, bar0.spots.first),
        LineBarSpot(bar1, 1, bar1.spots.first),
      ];
      expect(tooltipData.getTooltipColor(touched.first), isA<Color>());
      final items = tooltipData.getTooltipItems(touched);
      expect(items, hasLength(2));
      expect(items.first?.text, contains('Age'));
      expect(items.last?.text, contains('%'));

      await tester.tap(find.text('Use Percentile'));
      await tester.pumpAndSettle();
      expect(find.text('95th percentile target'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('supports partner calculator toggle, BMI persistence across tabs, and snapshot CRUD', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, initialLocation: AppRoutes.time),
      );
      await tester.pumpAndSettle();

      // Switch to Couple mode so Primary/Partner target toggle appears on Calculator tab.
      await tester.tap(find.text('Couple'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Personalised Calculator'));
      await tester.pumpAndSettle();

      expect(find.text('Factor Impact Breakdown'), findsOneWidget);
      expect(find.text('Lifestyle & Longevity Factors'), findsOneWidget);
      expect(find.text('BMI Calculator'), findsOneWidget);
      expect(find.byKey(const Key('calculator_target_selector')), findsOneWidget);

      // Switch calculator target to Partner and back to Primary.
      await tester.tap(find.text('Partner'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Primary Person'));
      await tester.pumpAndSettle();

      // Verify contextual ? help exists for every lifestyle factor and opens cleanly.
      final exerciseHelp = find.byWidgetPredicate(
        (w) => w is HelpInfoButton && w.helpId == 'factor_exercise',
      );
      expect(exerciseHelp, findsOneWidget);
      await tester.ensureVisible(exerciseHelp);
      await tester.tap(exerciseHelp);
      await tester.pumpAndSettle();
      expect(find.byType(HelpArticleDialog), findsOneWidget);
      expect(find.textContaining('150 to 300 minutes'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      // Test BMI calculator invalid input -> valid input -> Apply -> persists across tab switch (TD-06).
      await tester.ensureVisible(find.byKey(const Key('bmi_height_field')));
      await tester.enterText(find.byKey(const Key('bmi_height_field')), '50');
      await tester.pumpAndSettle();
      expect(
        find.text('Enter height (100–250 cm) and weight (25–300 kg).'),
        findsOneWidget,
      );

      await tester.enterText(find.byKey(const Key('bmi_height_field')), '175');
      await tester.enterText(find.byKey(const Key('bmi_weight_field')), '100');
      await tester.pumpAndSettle();
      expect(find.textContaining('BMI 32.7'), findsOneWidget);

      await tester.tap(find.byKey(const Key('bmi_apply_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('BMI 32.7 applied'), findsOneWidget);

      // Switch away to Overview tab and back to Calculator tab -> BMI stays 175 / 100.
      await tester.tap(find.text('Percentiles & Curve'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Personalised Calculator'));
      await tester.pumpAndSettle();
      expect(find.text('BMI 32.7 — Obese (BMI >= 30)'), findsOneWidget);

      // Enter snapshot label and save.
      await tester.ensureVisible(find.text('Save Snapshot'));
      await tester.enterText(
        find.byType(TextField).last,
        'My 2026 Longevity Plan',
      );
      await tester.tap(find.text('Save Snapshot'));
      await tester.pumpAndSettle();

      expect(find.textContaining('My 2026 Longevity Plan'), findsWidgets);
      expect(find.text('Active'), findsOneWidget);

      // Delete saved snapshot (now guarded by confirmation dialog `TD-33`).
      await tester.ensureVisible(find.byIcon(Icons.delete_outline));
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm_destructive_button')));
      await tester.pumpAndSettle();
      expect(find.textContaining('No snapshots saved yet'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('displays active snapshot, shows Unsaved changes badge on edit, and reverts cleanly', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      await db.saveLongevityAssessment(
        label: 'Latest Active Plan',
        currentAge: 68,
        biologicalSex: BiologicalSex.male,
        tableVersion: 'ALT_2020_22',
        baselineExpectancyYears: 17.89,
        totalAdjustmentYears: 3.0,
        adjustedExpectancyYears: 20.5,
        selectedPercentile: 95,
        planningHorizonAge: 100.5,
        assessedAt: DateTime(2026, 12, 1),
        factors: const [
          (factorKey: 'exercise', optionKey: 'vigorous', yearDelta: 3.0),
          (factorKey: 'smoking', optionKey: 'never', yearDelta: 1.0),
        ],
      );

      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, initialLocation: AppRoutes.time),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Using saved snapshot: Latest Active Plan (01/12/2026)'),
        findsOneWidget,
      );
      expect(find.text('Current Age 68'), findsOneWidget);
      expect(find.text('95th percentile target'), findsOneWidget);
      expect(find.byKey(const Key('unsaved_changes_badge')), findsNothing);

      // Increment age -> Unsaved changes badge & Revert button appear (TD-15).
      await tester.tap(find.byIcon(Icons.add_circle_outline).first);
      await tester.pumpAndSettle();
      expect(find.text('Current Age 69'), findsOneWidget);
      expect(find.byKey(const Key('unsaved_changes_badge')), findsOneWidget);

      await tester.tap(find.byKey(const Key('revert_snapshot_button')));
      await tester.pumpAndSettle();
      expect(find.text('Current Age 68'), findsOneWidget);
      expect(find.byKey(const Key('unsaved_changes_badge')), findsNothing);

      await disposeRetireMateTestApp(tester, db);
    });

    testWidgets('adapts cleanly on Compact phone viewport including stacked impact breakdown', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());

      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        buildRetireMateTestApp(db: db, initialLocation: AppRoutes.time),
      );
      await tester.pumpAndSettle();

      expect(find.byType(SurvivalCurveChart), findsOneWidget);

      // Also switch to Calculator tab on narrow phone to exercise stacked breakdown (TD-14).
      await tester.tap(find.text('Personalised Calculator'));
      await tester.pumpAndSettle();
      expect(find.text('Factor Impact Breakdown'), findsOneWidget);

      await disposeRetireMateTestApp(tester, db);
    });

    test('TimeL10nHelpers resolves all factor/option keys and signed deltas', () {
      final l10n = AppLocalizationsEnAu();
      expect(TimeL10nHelpers.factorLabel(l10n, 'unknown'), 'unknown');
      expect(TimeL10nHelpers.optionLabel(l10n, 'x', 'y'), 'y');
      expect(TimeL10nHelpers.formatSignedYears(2.5), '+2.5');
      expect(TimeL10nHelpers.formatSignedYears(-1.5), '-1.5');
      expect(TimeL10nHelpers.formatSignedYears(0.0), '0.0');
    });

    test('every longevity factor has a registered help article with valid HTTPS links', () async {
      final helpProvider = BundledHelpContentProvider(
        bundle: SyncFileAssetBundle(),
      );
      for (final factor in LongevityFactorCatalogue.factors) {
        final article = await helpProvider.getArticleById(
          'factor_${factor.key}',
        );
        expect(
          article,
          isNotNull,
          reason: 'Missing help article factor_${factor.key}',
        );
        expect(article!.links, isNotEmpty);
        expect(article.links.every((l) => l.isValidHttps), isTrue);
      }
    });
  });
}
