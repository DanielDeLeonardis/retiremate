import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_backup_service.dart';
import 'package:retiremate/features/electricity/domain/electricity_calculator.dart';
import 'package:retiremate/features/superannuation/domain/superannuation_models.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  late AppDatabase db;
  late DatabaseBackupService backupService;

  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    backupService = DatabaseBackupService(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase (3NF SQLite)', () {
    test('enforces PRAGMA foreign_keys = ON', () async {
      expect(await db.isForeignKeysEnabled(), isTrue);
      expect(
        () => db.addMember(
          householdId: 9999,
          name: 'Orphan Member',
          dateOfBirth: DateTime(1965, 1, 1),
          biologicalSex: BiologicalSex.female,
        ),
        throwsA(isA<SqliteException>()),
      );
    });

    test('upserts primary household and manages members cleanly', () async {
      expect(await db.getPrimaryHousehold(), isNull);

      final id1 = await db.upsertPrimaryHousehold(
        name: 'Alex Household',
        householdType: HouseholdType.single,
        stateTerritory: 'VIC',
      );
      final created = await db.getPrimaryHousehold();
      expect(created?.id, id1);
      expect(created?.name, 'Alex Household');
      expect(created?.householdType, 'single');

      final id2 = await db.upsertPrimaryHousehold(
        name: 'Alex & Jordan',
        householdType: HouseholdType.couple,
        stateTerritory: 'NSW',
      );
      expect(id2, id1);
      final updated = await db.getPrimaryHousehold();
      expect(updated?.name, 'Alex & Jordan');
      expect(updated?.householdType, 'couple');
      expect(updated?.stateTerritory, 'NSW');

      final memberId = await db.addMember(
        householdId: id1,
        name: 'Alex',
        dateOfBirth: DateTime(1964, 5, 12),
        biologicalSex: BiologicalSex.female,
      );
      final members = await db.getMembersForHousehold(id1);
      expect(members, hasLength(1));
      expect(members.first.id, memberId);

      // Update member in place.
      await db.updateMember(
        memberId: memberId,
        name: 'Alex Updated',
        dateOfBirth: DateTime(1963, 8, 20),
        biologicalSex: BiologicalSex.male,
      );
      final edited = (await db.getMembersForHousehold(id1)).single;
      expect(edited.name, 'Alex Updated');
      expect(edited.dateOfBirth, DateTime(1963, 8, 20));
      expect(edited.biologicalSex, BiologicalSex.male.name);

      await db.deleteMember(memberId);
      expect(await db.getMembersForHousehold(id1), isEmpty);
    });

    test('stores and updates app settings and regulatory schedules', () async {
      expect(await db.getSetting('theme'), isNull);
      await db.setSetting('theme', 'light');
      expect(await db.getSetting('theme'), 'light');
      await db.setSetting('theme', 'dark');
      expect(await db.getSetting('theme'), 'dark');

      final tableId1 = await db.upsertRegulatorySchedule(
        code: 'rba_inflation_target',
        name: 'RBA Target',
        authority: 'RBA',
        sourceUrl: 'https://www.rba.gov.au',
        effectiveFrom: DateTime(2024, 1, 1),
        values: const {'target_midpoint_pct': 2.5},
      );
      final tableId2 = await db.upsertRegulatorySchedule(
        code: 'rba_inflation_target',
        name: 'RBA Target Updated',
        authority: 'RBA',
        sourceUrl: 'https://www.rba.gov.au',
        effectiveFrom: DateTime(2024, 1, 1),
        values: const {'target_midpoint_pct': 2.6, 'target_low_pct': 2.0},
      );

      expect(tableId2, tableId1);
      final tables = await db.getAllRegulatoryRateTables();
      expect(tables, hasLength(1));
      expect(tables.first.name, 'RBA Target Updated');

      final values = await db.getRegulatoryValues(tableId1);
      expect(values['target_midpoint_pct'], 2.6);
      expect(values['target_low_pct'], 2.0);
    });
  });

  group('DatabaseBackupService', () {
    test('round-trips full database snapshot cleanly across instances', () async {
      final householdId = await db.upsertPrimaryHousehold(
        name: 'Demo Household',
        householdType: HouseholdType.couple,
        stateTerritory: 'VIC',
      );
      await db.addMember(
        householdId: householdId,
        name: 'Alex',
        dateOfBirth: DateTime(1963, 4, 10),
        biologicalSex: BiologicalSex.female,
      );
      await db.setSetting('planning_horizon_percentile', '90');
      await db.upsertRegulatorySchedule(
        code: 'ato_super_caps',
        name: 'ATO Caps',
        authority: 'ATO',
        sourceUrl: 'https://www.ato.gov.au',
        effectiveFrom: DateTime(2025, 7, 1),
        effectiveTo: DateTime(2026, 6, 30),
        values: const {'concessional_cap_aud': 30000.0},
      );

      await db.saveLongevityAssessment(
        label: 'Custom Horizon Plan',
        currentAge: 63,
        biologicalSex: BiologicalSex.female,
        tableVersion: 'ALT_2020_22',
        baselineExpectancyYears: 24.67,
        totalAdjustmentYears: 2.0,
        adjustedExpectancyYears: 26.5,
        selectedPercentile: 90,
        planningHorizonAge: 102.0,
        customHorizonAge: 102.0,
        factors: const [
          (factorKey: 'exercise', optionKey: 'moderate', yearDelta: 1.5),
        ],
      );

      final jsonSnapshot = await backupService.exportToJson();

      final restoredDb = AppDatabase(NativeDatabase.memory());
      addTearDown(restoredDb.close);
      final restoredService = DatabaseBackupService(restoredDb);

      await restoredService.restoreFromJson(jsonSnapshot);

      final household = await restoredDb.getPrimaryHousehold();
      expect(household?.name, 'Demo Household');
      final members = await restoredDb.getMembersForHousehold(household!.id);
      expect(members, hasLength(1));
      expect(members.first.name, 'Alex');
      expect(await restoredDb.getSetting('planning_horizon_percentile'), '90');
      final tables = await restoredDb.getAllRegulatoryRateTables();
      expect(tables, hasLength(1));
      expect(
        (await restoredDb.getRegulatoryValues(
          tables.first.id,
        ))['concessional_cap_aud'],
        30000.0,
      );
      final assessments =
          await restoredDb.watchLongevityAssessments().first;
      expect(assessments, hasLength(1));
      expect(assessments.single.customHorizonAge, 102.0);
    });

    test('rejects malformed or incompatible backup payloads', () async {
      await expectLater(
        () => backupService.restoreFromJson('{bad json'),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson('[]'),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson('{"backupVersion": 99}'),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson('{"backupVersion": 1}'),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson(
          '{"backupVersion": 1, "tables": {"household_profiles": "bad"}}',
        ),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson(
          '{"backupVersion": 1, "tables": {"household_profiles": [123], "members": [], "regulatory_rate_tables": [], "regulatory_rate_values": [], "app_settings": []}}',
        ),
        throwsA(isA<BackupFormatException>()),
      );
      await expectLater(
        () => backupService.restoreFromJson(
          '{"backupVersion": 1, "tables": {"household_profiles": [{"id": "not_int"}], "members": [], "regulatory_rate_tables": [], "regulatory_rate_values": [], "app_settings": []}}',
        ),
        throwsA(isA<BackupFormatException>()),
      );
      expect(
        const BackupFormatException('msg').toString(),
        'BackupFormatException: msg',
      );
    });
  });

  group('Schema Forward Migrations (TD-28)', () {
    void createV1Tables(sqlite.Database raw) {
      raw.execute('''
        CREATE TABLE household_profiles (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          household_type TEXT NOT NULL,
          state_territory TEXT NOT NULL,
          created_at INTEGER NOT NULL DEFAULT 0,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
      raw.execute('''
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
      raw.execute('''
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
      raw.execute('''
        CREATE TABLE regulatory_rate_values (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          rate_table_id INTEGER NOT NULL REFERENCES regulatory_rate_tables(id) ON DELETE CASCADE,
          metric_key TEXT NOT NULL,
          metric_value REAL NOT NULL
        );
      ''');
      raw.execute('''
        CREATE TABLE app_settings (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          setting_key TEXT NOT NULL UNIQUE,
          setting_value TEXT NOT NULL,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');
    }

    test('migrates cleanly from v1 -> v4 preserving existing household & settings', () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA user_version = 1;');
      createV1Tables(raw);
      raw.execute(
        'INSERT INTO household_profiles (name, household_type, state_territory) '
        "VALUES ('V1 Household', 'single', 'VIC');",
      );
      raw.execute(
        'INSERT INTO app_settings (setting_key, setting_value) '
        "VALUES ('app_theme_mode', 'dark');",
      );

      final migrated = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(migrated.close);

      expect(await migrated.isForeignKeysEnabled(), isTrue);
      final profile = await migrated.getPrimaryHousehold();
      expect(profile?.name, 'V1 Household');
      expect(await migrated.watchSetting('app_theme_mode').first, 'dark');

      // v2/v3 tables & columns exist and accept inserts cleanly.
      final snapId = await migrated.saveLongevityAssessment(
        label: 'Post-Migration Plan',
        currentAge: 62,
        biologicalSex: BiologicalSex.female,
        tableVersion: 'ALT_2020_22',
        baselineExpectancyYears: 25.0,
        totalAdjustmentYears: 1.5,
        adjustedExpectancyYears: 26.5,
        selectedPercentile: 90,
        planningHorizonAge: 98.0,
        customHorizonAge: 99.0,
        factors: const [],
      );
      expect(snapId, greaterThan(0));

      // v4 tables exist and accept inserts cleanly.
      final unknown = await migrated.incomeExpenseDao.ensureUnknownReferences();
      expect(unknown.serviceId, greaterThan(0));
    });

    test('migrates cleanly from v2 -> v4 adding custom_horizon_age and Income & Expense tables', () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA user_version = 2;');
      createV1Tables(raw);
      raw.execute('''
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
      raw.execute('''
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
      raw.execute('''
        CREATE TABLE longevity_factor_inputs (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          assessment_id INTEGER NOT NULL REFERENCES longevity_assessments(id) ON DELETE CASCADE,
          factor_key TEXT NOT NULL,
          selected_option_key TEXT NOT NULL,
          year_delta REAL NOT NULL
        );
      ''');
      raw.execute(
        'INSERT INTO longevity_assessments '
        '(label, current_age, biological_sex, table_version, baseline_expectancy_years, '
        'total_adjustment_years, adjusted_expectancy_years, selected_percentile, planning_horizon_age) '
        "VALUES ('V2 Snapshot', 64, 'male', 'ALT_2020_22', 20.5, 1.0, 21.5, 90, 96.0);",
      );

      final migrated = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(migrated.close);

      expect(await migrated.isForeignKeysEnabled(), isTrue);
      final assessments = await migrated.watchLongevityAssessments().first;
      expect(assessments, hasLength(1));
      expect(assessments.single.label, 'V2 Snapshot');
      expect(assessments.single.customHorizonAge, isNull);

      final unknown = await migrated.incomeExpenseDao.ensureUnknownReferences();
      expect(unknown.accountId, greaterThan(0));
    });

    test('migrates cleanly from v4 -> v5 adding services.is_cash defaulting to true', () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA user_version = 4;');
      createV1Tables(raw);
      raw.execute('''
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
      raw.execute('''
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
      raw.execute('''
        CREATE TABLE longevity_factor_inputs (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          assessment_id INTEGER NOT NULL REFERENCES longevity_assessments(id) ON DELETE CASCADE,
          factor_key TEXT NOT NULL,
          selected_option_key TEXT NOT NULL,
          year_delta REAL NOT NULL
        );
      ''');
      raw.execute('''
        CREATE TABLE services (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL UNIQUE,
          is_investment INTEGER NOT NULL DEFAULT 0,
          is_tax INTEGER NOT NULL DEFAULT 0,
          is_discretionary INTEGER NOT NULL DEFAULT 0,
          notes TEXT NULL,
          is_system_unknown INTEGER NOT NULL DEFAULT 0
        );
      ''');
      raw.execute(
        'INSERT INTO services (name, is_investment, is_tax, is_discretionary) '
        "VALUES ('Legacy Groceries', 0, 0, 0);",
      );

      final migrated = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(migrated.close);

      expect(await migrated.isForeignKeysEnabled(), isTrue);
      final services = await migrated.incomeExpenseDao.getAllServices();
      expect(services, hasLength(1));
      expect(services.single.name, 'Legacy Groceries');
      expect(services.single.isCash, isTrue);

      // New service can explicitly opt out of Cash (e.g. non-cash DRP / franking).
      final nonCashId = await migrated.incomeExpenseDao.saveService(
        name: 'DRP Reinvestment',
        isCash: false,
        isInvestment: true,
        isTax: true,
        isDiscretionary: false,
      );
      final updated = await migrated.incomeExpenseDao.getAllServices();
      final drp = updated.firstWhere((s) => s.id == nonCashId);
      expect(drp.isCash, isFalse);

      // Verify v5 backup round-trip preserves both isCash=true and isCash=false
      // on a complete v5 database.
      final fullDb = AppDatabase(NativeDatabase.memory());
      addTearDown(fullDb.close);
      await fullDb.incomeExpenseDao.saveService(
        name: 'Cash Groceries',
        isInvestment: false,
        isTax: false,
        isDiscretionary: false,
      );
      await fullDb.incomeExpenseDao.saveService(
        name: 'DRP Reinvestment',
        isCash: false,
        isInvestment: true,
        isTax: true,
        isDiscretionary: false,
      );
      final jsonSnap = await DatabaseBackupService(fullDb).exportToJson();
      final restored = AppDatabase(NativeDatabase.memory());
      addTearDown(restored.close);
      await DatabaseBackupService(restored).restoreFromJson(jsonSnap);
      final restoredServices = await restored.incomeExpenseDao.getAllServices();
      expect(
        restoredServices.firstWhere((s) => s.name == 'Cash Groceries').isCash,
        isTrue,
      );
      expect(
        restoredServices.firstWhere((s) => s.name == 'DRP Reinvestment').isCash,
        isFalse,
      );
    });

    test('migrates cleanly from v5 -> v6 creating electricity tables and round-trips v6 backup', () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA user_version = 5;');
      createV1Tables(raw);
      raw.execute('''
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
      raw.execute('''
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
      raw.execute('''
        CREATE TABLE longevity_factor_inputs (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          assessment_id INTEGER NOT NULL REFERENCES longevity_assessments(id) ON DELETE CASCADE,
          factor_key TEXT NOT NULL,
          selected_option_key TEXT NOT NULL,
          year_delta REAL NOT NULL
        );
      ''');
      raw.execute('''
        CREATE TABLE services (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL UNIQUE,
          is_cash INTEGER NOT NULL DEFAULT 1,
          is_investment INTEGER NOT NULL DEFAULT 0,
          is_tax INTEGER NOT NULL DEFAULT 0,
          is_discretionary INTEGER NOT NULL DEFAULT 0,
          notes TEXT NULL,
          is_system_unknown INTEGER NOT NULL DEFAULT 0
        );
      ''');

      final migrated = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(migrated.close);
      expect(await migrated.isForeignKeysEnabled(), isTrue);

      final billId = await migrated.electricityDao.saveBill(
        ElectricityBillInput(
          startDate: DateTime(2026, 6, 15),
          endDate: DateTime(2026, 9, 14),
          retailer: 'AusGrid Energy',
          peakAmount: 360.0,
          offPeakAmount: 280.0,
          dailySupplyAmount: 138.0,
          solarExportAmount: -190.0,
        ),
      );
      expect(billId, greaterThan(0));
      expect(await migrated.electricityDao.getAllPeriods(), hasLength(2));

      // Verify full v6 backup & restore preserves electricity bills + child periods.
      final fullDb = AppDatabase(NativeDatabase.memory());
      addTearDown(fullDb.close);
      await fullDb.electricityDao.saveBill(
        ElectricityBillInput(
          startDate: DateTime(2026, 6, 15),
          endDate: DateTime(2026, 9, 14),
          retailer: 'AusGrid Energy',
          planName: 'Solar Saver',
          peakAmount: 360.0,
          offPeakAmount: 280.0,
          dailySupplyAmount: 138.0,
          solarExportAmount: -190.0,
          billReliefAmount: -75.0,
          peakKwh: 700.0,
          solarExportKwh: 1100.0,
        ),
        now: DateTime(2026, 9, 20),
      );
      final snap = await DatabaseBackupService(fullDb).exportToJson();
      final restored = AppDatabase(NativeDatabase.memory());
      addTearDown(restored.close);
      await DatabaseBackupService(restored).restoreFromJson(snap);
      final restoredBills = await restored.electricityDao.getAllBillsWithPeriods();
      expect(restoredBills, hasLength(1));
      expect(restoredBills.single.bill.retailer, 'AusGrid Energy');
      expect(restoredBills.single.periods, hasLength(2));
    });

    test('migrates cleanly from v6 -> v7 creating superannuation tables and round-trips v7 backup', () async {
      final raw = sqlite.sqlite3.openInMemory();
      raw.execute('PRAGMA user_version = 6;');
      createV1Tables(raw);
      raw.execute('''
        CREATE TABLE electricity_bills (
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          start_date INTEGER NOT NULL,
          end_date INTEGER NOT NULL,
          retailer TEXT NULL,
          plan_name TEXT NULL,
          peak_amount REAL NOT NULL DEFAULT 0.0,
          off_peak_amount REAL NOT NULL DEFAULT 0.0,
          shoulder_amount REAL NOT NULL DEFAULT 0.0,
          daily_supply_amount REAL NOT NULL DEFAULT 0.0,
          solar_export_amount REAL NOT NULL DEFAULT 0.0,
          bill_relief_amount REAL NOT NULL DEFAULT 0.0,
          credit_non_billable_amount REAL NOT NULL DEFAULT 0.0,
          reversed_charge_amount REAL NOT NULL DEFAULT 0.0,
          peak_kwh REAL NULL,
          off_peak_kwh REAL NULL,
          shoulder_kwh REAL NULL,
          solar_export_kwh REAL NULL,
          notes TEXT NULL,
          created_at INTEGER NOT NULL DEFAULT 0,
          updated_at INTEGER NOT NULL DEFAULT 0
        );
      ''');

      final migrated = AppDatabase(NativeDatabase.opened(raw));
      addTearDown(migrated.close);
      expect(await migrated.isForeignKeysEnabled(), isTrue);

      final accId = await migrated.superannuationDao.saveAccount(
        const SuperAccountInput(
          fundName: 'AustralianSuper',
          accountName: 'Accumulation',
          phase: SuperAccountPhase.accumulation,
        ),
      );
      expect(accId, greaterThan(0));
      await migrated.superannuationDao.saveInvestmentStrategy(
        accountId: accId,
        effectiveDate: DateTime(2026, 7, 1),
        allocations: const [
          SuperInvestmentAllocationInput(
            categoryName: 'Growth',
            allocationPct: 70,
          ),
          SuperInvestmentAllocationInput(
            categoryName: 'Indexed',
            allocationPct: 30,
          ),
        ],
      );
      await migrated.superannuationDao.saveNomination(
        SuperNominationInput(
          accountId: accId,
          nominationType: SuperNominationType.bindingLapsing,
          effectiveDate: DateTime(2025, 7, 1),
          expiryDate: DateTime(2028, 7, 1),
          beneficiaries: const [
            SuperBeneficiaryInput(
              beneficiaryName: 'Jordan',
              relationship: SuperBeneficiaryRelationship.spouse,
              isTaxDependant: true,
              allocationPct: 100,
            ),
          ],
        ),
      );
      await migrated.superannuationDao.saveStatement(
        SuperStatementInput(
          accountId: accId,
          statementDate: DateTime(2026, 6, 30),
          salaryAmount: 120000.0,
          openingBalance: 400000.0,
          paymentsIn: 25000.0,
          insurancePremiums: -1100.0,
          fixedCosts: -260.0,
          netTax: -3750.0,
          investmentEarnings: 36000.0,
          withdrawalBenefit: 455890.0,
        ),
      );

      // Full v7 backup & restore round-trip across all 27 tables.
      final fullDb = AppDatabase(NativeDatabase.memory());
      addTearDown(fullDb.close);
      final fAccId = await fullDb.superannuationDao.saveAccount(
        const SuperAccountInput(
          fundName: 'UniSuper',
          accountName: 'Flexi Pension',
          phase: SuperAccountPhase.pension,
          taxFreeComponent: 200000.0,
          taxableComponent: 350000.0,
        ),
        now: DateTime(2026, 7, 1),
      );
      await fullDb.superannuationDao.saveInvestmentStrategy(
        accountId: fAccId,
        effectiveDate: DateTime(2026, 7, 1),
        allocations: const [
          SuperInvestmentAllocationInput(
            categoryName: 'Balanced',
            allocationPct: 100,
          ),
        ],
      );
      await fullDb.superannuationDao.saveNomination(
        SuperNominationInput(
          accountId: fAccId,
          nominationType: SuperNominationType.bindingNonLapsing,
          effectiveDate: DateTime(2025, 1, 1),
          beneficiaries: const [
            SuperBeneficiaryInput(
              beneficiaryName: 'Alex',
              relationship: SuperBeneficiaryRelationship.spouse,
              isTaxDependant: true,
              allocationPct: 100,
            ),
          ],
        ),
        now: DateTime(2026, 7, 1),
      );
      await fullDb.superannuationDao.saveStatement(
        SuperStatementInput(
          accountId: fAccId,
          statementDate: DateTime(2026, 6, 30),
          openingBalance: 550000.0,
          paymentsOut: -27500.0,
          fixedCosts: -320.0,
          investmentEarnings: 41250.0,
        ),
        now: DateTime(2026, 7, 1),
      );

      final snap = await DatabaseBackupService(fullDb).exportToJson();
      final restored = AppDatabase(NativeDatabase.memory());
      addTearDown(restored.close);
      await DatabaseBackupService(restored).restoreFromJson(snap);
      final restoredAccs = await restored.superannuationDao.getAllAccounts();
      expect(restoredAccs, hasLength(1));
      expect(restoredAccs.single.fundName, 'UniSuper');
      expect(
        await restored.superannuationDao.getStatementsForAccount(fAccId),
        hasLength(1),
      );
    });
  });
}
