import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_backup_service.dart';
import 'package:retiremate/core/database/database_providers.dart';
import 'package:retiremate/core/time/clock_provider.dart';
import 'package:retiremate/features/time/application/time_providers.dart';
import 'package:retiremate/features/time/data/abs_life_table_repository.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../helpers/test_asset_bundle.dart';

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  group('Drift Schema Migrations (v1 -> v3 & v2 -> v3) & Time Persistence', () {
    test('migrates cleanly from schemaVersion 1 to 3 preserving existing data', () async {
      final rawDb = sqlite.sqlite3.openInMemory();
      rawDb.execute('PRAGMA user_version = 1;');
      rawDb.execute('''
        CREATE TABLE household_profiles (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          household_type TEXT NOT NULL,
          state_territory TEXT NOT NULL,
          created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
          updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
        );
      ''');
      rawDb.execute('''
        CREATE TABLE members (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          household_id INTEGER NOT NULL REFERENCES household_profiles(id) ON DELETE CASCADE,
          name TEXT NOT NULL,
          date_of_birth INTEGER NOT NULL,
          biological_sex TEXT NOT NULL,
          created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
          updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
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
          effective_to INTEGER NULL,
          UNIQUE(code, effective_from)
        );
      ''');
      rawDb.execute('''
        CREATE TABLE regulatory_rate_values (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          rate_table_id INTEGER NOT NULL REFERENCES regulatory_rate_tables(id) ON DELETE CASCADE,
          metric_key TEXT NOT NULL,
          metric_value REAL NOT NULL,
          UNIQUE(rate_table_id, metric_key)
        );
      ''');
      rawDb.execute('''
        CREATE TABLE app_settings (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          setting_key TEXT NOT NULL UNIQUE,
          setting_value TEXT NOT NULL,
          updated_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
        );
      ''');
      rawDb.execute(
        "INSERT INTO household_profiles (name, household_type, state_territory) VALUES ('Migrated Household', 'single', 'VIC');",
      );

      final db = AppDatabase(NativeDatabase.opened(rawDb));
      addTearDown(db.close);

      final household = await db.getPrimaryHousehold();
      expect(household?.name, 'Migrated Household');

      final repo = AbsLifeTableRepository(
        database: db,
        bundle: SyncFileAssetBundle(),
      );
      final dataset = await repo.loadAndSeedDataset();
      expect(dataset.maleEntries.length, 110);
      expect(dataset.femaleEntries.length, 110);

      final seededRows = await db.getAbsLifeTableRows(
        tableVersion: dataset.tableVersion,
        biologicalSex: BiologicalSex.male,
      );
      expect(seededRows.length, 110);

      final assessmentId = await repo.saveAssessment(
        label: 'Baseline 2026',
        currentAge: 62,
        biologicalSex: BiologicalSex.female,
        tableVersion: dataset.tableVersion,
        baselineExpectancyYears: 25.56,
        totalAdjustmentYears: 3.5,
        adjustedExpectancyYears: 28.9,
        selectedPercentile: 90,
        planningHorizonAge: 97.4,
        customHorizonAge: 99.0,
        factors: const [
          (factorKey: 'exercise', optionKey: 'moderate', yearDelta: 1.5),
          (factorKey: 'smoking', optionKey: 'never', yearDelta: 1.0),
        ],
      );
      final factors = await repo.getFactorInputs(assessmentId);
      expect(factors, hasLength(2));

      final backupJson = await DatabaseBackupService(db).exportToJson();
      final restoredDb = AppDatabase(NativeDatabase.memory());
      addTearDown(restoredDb.close);
      await DatabaseBackupService(restoredDb).restoreFromJson(backupJson);
      final restoredFactors = await restoredDb.getLongevityFactorInputs(
        assessmentId,
      );
      expect(restoredFactors, hasLength(2));

      await repo.deleteAssessment(assessmentId);
      expect(await repo.getFactorInputs(assessmentId), isEmpty);
    });

    test('migrates cleanly from schemaVersion 2 to 3 adding custom_horizon_age', () async {
      final rawDb = sqlite.sqlite3.openInMemory();
      rawDb.execute('PRAGMA user_version = 2;');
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
      rawDb.execute('''
        INSERT INTO longevity_assessments
          (label, current_age, biological_sex, table_version, baseline_expectancy_years, total_adjustment_years, adjusted_expectancy_years, selected_percentile, planning_horizon_age, assessed_at)
        VALUES ('Legacy v2', 65, 'female', 'ALT_2020_22', 22.8, 1.0, 23.8, 90, 96.0, 1751328000);
      ''');

      final db = AppDatabase(NativeDatabase.opened(rawDb));
      addTearDown(db.close);

      final existing = await db.watchLongevityAssessments().first;
      expect(existing, hasLength(1));
      expect(existing.single.label, 'Legacy v2');
      expect(existing.single.customHorizonAge, isNull);
    });
  });

  group('TimeCalculatorNotifier, Settings Hydration, Partner Factors & Projection', () {
    test('updates planningHorizonProvider reactively, supports partner factors, and persists snapshots', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          absLifeTableRepositoryProvider.overrideWithValue(
            AbsLifeTableRepository(
              database: db,
              bundle: SyncFileAssetBundle(),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final dataset = await container.read(lifeTableDatasetProvider.future);
      final initialHorizon =
          container.read(planningHorizonProvider).requireValue;
      expect(initialHorizon.selectedPercentile, 90);
      expect(initialHorizon.isCouple, isFalse);

      final notifier = container.read(timeCalculatorProvider.notifier);

      await notifier.setPlanningPercentile(95);
      final p95Horizon = container.read(planningHorizonProvider).requireValue;
      expect(p95Horizon.selectedPercentile, 95);
      expect(
        p95Horizon.effectiveHorizonAge,
        greaterThan(initialHorizon.effectiveHorizonAge),
      );
      expect(await db.getSetting(TimeSettingKeys.planningPercentile), '95');

      await notifier.setCustomHorizonAge(99.5);
      final customHorizon =
          container.read(planningHorizonProvider).requireValue;
      expect(customHorizon.effectiveHorizonAge, 99.5);
      expect(customHorizon.customOverrideAge, 99.5);

      await notifier.setCustomHorizonAge(null);
      expect(
        container.read(planningHorizonProvider).requireValue.customOverrideAge,
        isNull,
      );

      // Couple mode with independent partner lifestyle adjustments.
      notifier
        ..setCoupleMode(true)
        ..setPrimaryAge(64)
        ..setPrimarySex(BiologicalSex.male)
        ..setPartnerAge(62)
        ..setPartnerSex(BiologicalSex.female)
        ..setFactorOption('exercise', 'vigorous');
      final coupleBaselinePartner =
          container.read(planningHorizonProvider).requireValue;

      notifier
        ..setCalculatorTarget(CalculatorTarget.partner)
        ..setFactorOption('smoking', 'current_heavy')
        ..setFactorOption('exercise', 'sedentary');
      final coupleAdjustedPartner =
          container.read(planningHorizonProvider).requireValue;
      expect(
        coupleAdjustedPartner.partnerTargetAge!,
        lessThan(coupleBaselinePartner.partnerTargetAge!),
      );
      expect(
        coupleAdjustedPartner.effectiveHorizonAge,
        lessThan(coupleBaselinePartner.effectiveHorizonAge),
      );

      // Resetting factors while targeting partner resets only partner factors.
      notifier.resetFactors();
      expect(
        container.read(timeCalculatorProvider).partnerFactorSelections['smoking'],
        'never',
      );
      expect(
        container.read(timeCalculatorProvider).factorSelections['exercise'],
        'vigorous',
      );

      // Persist BMI measurements and switch back to primary.
      await notifier.setBmiMeasurements(heightCm: 180, weightKg: 82);
      expect(await db.getSetting(TimeSettingKeys.bmiHeightCm), '180.0');
      expect(await db.getSetting(TimeSettingKeys.bmiWeightKg), '82.0');

      notifier.setCalculatorTarget(CalculatorTarget.primary);
      final snapId = await notifier.saveSnapshot(
        label: 'Couple Active Plan',
        dataset: dataset,
      );
      expect(snapId, greaterThan(0));
      await notifier.deleteSnapshot(snapId);
    });

    test('hydrates saved AppSettings (percentile, custom horizon, BMI) on startup', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await db.setSetting(TimeSettingKeys.planningPercentile, '75');
      await db.setSetting(TimeSettingKeys.customHorizonAge, '97.5');
      await db.setSetting(TimeSettingKeys.bmiHeightCm, '182');
      await db.setSetting(TimeSettingKeys.bmiWeightKg, '85');

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          absLifeTableRepositoryProvider.overrideWithValue(
            AbsLifeTableRepository(
              database: db,
              bundle: SyncFileAssetBundle(),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final sub = container.listen(timeCalculatorProvider, (_, _) {});
      addTearDown(sub.close);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final hydrated = container.read(timeCalculatorProvider);
      expect(hydrated.hydratedFromSettings, isTrue);
      expect(hydrated.selectedPercentile, 75);
      expect(hydrated.customHorizonAge, 97.5);
      expect(hydrated.bmiHeightCm, 182.0);
      expect(hydrated.bmiWeightKg, 85.0);
    });

    test('loads latest snapshot with customHorizonAge, reverts unsaved edits, and falls back on delete', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = AbsLifeTableRepository(
        database: db,
        bundle: SyncFileAssetBundle(),
      );
      final dataset = await repo.loadAndSeedDataset();

      final olderId = await repo.saveAssessment(
        label: 'Older 2025 Plan',
        currentAge: 60,
        biologicalSex: BiologicalSex.male,
        tableVersion: dataset.tableVersion,
        baselineExpectancyYears: 24.47,
        totalAdjustmentYears: -3.0,
        adjustedExpectancyYears: 21.8,
        selectedPercentile: 75,
        planningHorizonAge: 88.0,
        assessedAt: DateTime(2025, 6, 1),
        factors: const [
          (factorKey: 'exercise', optionKey: 'sedentary', yearDelta: -2.5),
        ],
      );
      final latestId = await repo.saveAssessment(
        label: 'Latest 2026 Plan',
        currentAge: 66,
        biologicalSex: BiologicalSex.male,
        tableVersion: dataset.tableVersion,
        baselineExpectancyYears: 19.48,
        totalAdjustmentYears: 3.0,
        adjustedExpectancyYears: 22.2,
        selectedPercentile: 95,
        planningHorizonAge: 103.5,
        customHorizonAge: 103.5,
        assessedAt: DateTime(2026, 7, 1),
        factors: const [
          (factorKey: 'exercise', optionKey: 'vigorous', yearDelta: 3.0),
          (factorKey: 'smoking', optionKey: 'never', yearDelta: 1.0),
        ],
      );

      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => DateTime(2026, 7, 1)),
          absLifeTableRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      final sub = container.listen(timeCalculatorProvider, (_, _) {});
      addTearDown(sub.close);
      await container.read(lifeTableDatasetProvider.future);
      await container.read(longevityAssessmentsProvider.future);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final state = container.read(timeCalculatorProvider);
      expect(state.activeSnapshotId, latestId);
      expect(state.activeSnapshotLabel, 'Latest 2026 Plan');
      expect(state.primaryAge, 66);
      expect(state.primarySex, BiologicalSex.male);
      expect(state.selectedPercentile, 95);
      expect(state.customHorizonAge, 103.5);
      expect(state.factorSelections['exercise'], 'vigorous');
      expect(state.hasUnsavedEdits, isFalse);

      // Edit a factor -> hasUnsavedEdits becomes true -> revert restores it.
      final notifier = container.read(timeCalculatorProvider.notifier);
      notifier.setFactorOption('exercise', 'sedentary');
      expect(container.read(timeCalculatorProvider).hasUnsavedEdits, isTrue);
      expect(
        container.read(timeCalculatorProvider).factorSelections['exercise'],
        'sedentary',
      );

      await notifier.revertToActiveSnapshot();
      expect(container.read(timeCalculatorProvider).hasUnsavedEdits, isFalse);
      expect(
        container.read(timeCalculatorProvider).factorSelections['exercise'],
        'vigorous',
      );
      expect(container.read(timeCalculatorProvider).customHorizonAge, 103.5);

      // Deleting the latest snapshot falls back to the older one.
      await notifier.deleteSnapshot(latestId);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      final fallbackState = container.read(timeCalculatorProvider);
      expect(fallbackState.activeSnapshotId, olderId);
      expect(fallbackState.activeSnapshotLabel, 'Older 2025 Plan');
      expect(fallbackState.primaryAge, 60);
      expect(fallbackState.customHorizonAge, isNull);
      expect(fallbackState.factorSelections['exercise'], 'sedentary');
    });

    test('calculateCompletedAge accounts for birthday before and after reference date', () {
      expect(
        calculateCompletedAge(
          DateTime(1964, 12, 1),
          referenceDate: DateTime(2026, 6, 1),
        ),
        61,
      );
      expect(
        calculateCompletedAge(
          DateTime(1964, 3, 1),
          referenceDate: DateTime(2026, 6, 1),
        ),
        62,
      );
    });
  });
}
