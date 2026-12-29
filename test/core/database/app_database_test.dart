import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/core/database/database_backup_service.dart';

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
}
