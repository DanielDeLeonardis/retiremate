import 'package:drift/drift.dart';

import '../app_database.dart';
import 'backup_codec.dart';

/// Backup codec for core tables (`household_profiles`, `members`,
/// `regulatory_rate_tables`, `regulatory_rate_values`, `app_settings`).
class CoreBackupCodec implements DomainBackupCodec {
  const CoreBackupCodec();

  @override
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target) async {
    final households = await db.select(db.householdProfiles).get();
    final members = await db.select(db.members).get();
    final rateTables = await db.select(db.regulatoryRateTables).get();
    final rateValues = await db.select(db.regulatoryRateValues).get();
    final settings = await db.select(db.appSettings).get();

    target['household_profiles'] = [
      for (final h in households)
        {
          'id': h.id,
          'name': h.name,
          'householdType': h.householdType,
          'stateTerritory': h.stateTerritory,
          'createdAt': h.createdAt.toUtc().toIso8601String(),
          'updatedAt': h.updatedAt.toUtc().toIso8601String(),
        },
    ];
    target['members'] = [
      for (final m in members)
        {
          'id': m.id,
          'householdId': m.householdId,
          'name': m.name,
          'dateOfBirth': m.dateOfBirth.toUtc().toIso8601String(),
          'biologicalSex': m.biologicalSex,
          'createdAt': m.createdAt.toUtc().toIso8601String(),
          'updatedAt': m.updatedAt.toUtc().toIso8601String(),
        },
    ];
    target['regulatory_rate_tables'] = [
      for (final r in rateTables)
        {
          'id': r.id,
          'code': r.code,
          'name': r.name,
          'authority': r.authority,
          'sourceUrl': r.sourceUrl,
          'effectiveFrom': r.effectiveFrom.toUtc().toIso8601String(),
          'effectiveTo': r.effectiveTo?.toUtc().toIso8601String(),
        },
    ];
    target['regulatory_rate_values'] = [
      for (final v in rateValues)
        {
          'id': v.id,
          'rateTableId': v.rateTableId,
          'metricKey': v.metricKey,
          'metricValue': v.metricValue,
        },
    ];
    target['app_settings'] = [
      for (final s in settings)
        {
          'id': s.id,
          'settingKey': s.settingKey,
          'settingValue': s.settingValue,
          'updatedAt': s.updatedAt.toUtc().toIso8601String(),
        },
    ];
  }

  @override
  void validateTables(Map<String, Object?> tables) {
    BackupJsonHelpers.requireList(tables, 'household_profiles');
    BackupJsonHelpers.requireList(tables, 'members');
    BackupJsonHelpers.requireList(tables, 'regulatory_rate_tables');
    BackupJsonHelpers.requireList(tables, 'regulatory_rate_values');
    BackupJsonHelpers.requireList(tables, 'app_settings');
  }

  @override
  Future<void> clearTables(AppDatabase db) async {
    await db.delete(db.members).go();
    await db.delete(db.householdProfiles).go();
    await db.delete(db.regulatoryRateValues).go();
    await db.delete(db.regulatoryRateTables).go();
    await db.delete(db.appSettings).go();
  }

  @override
  Future<void> restoreTables(
    AppDatabase db,
    Map<String, Object?> tables,
  ) async {
    for (final row in BackupJsonHelpers.requireList(
      tables,
      'household_profiles',
    )) {
      await db.into(db.householdProfiles).insert(
            HouseholdProfilesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              name: BackupJsonHelpers.requireString(row, 'name'),
              householdType:
                  BackupJsonHelpers.requireString(row, 'householdType'),
              stateTerritory:
                  BackupJsonHelpers.requireString(row, 'stateTerritory'),
              createdAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'createdAt'),
                ),
              ),
              updatedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'updatedAt'),
                ),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.requireList(tables, 'members')) {
      await db.into(db.members).insert(
            MembersCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              householdId: BackupJsonHelpers.requireInt(row, 'householdId'),
              name: BackupJsonHelpers.requireString(row, 'name'),
              dateOfBirth: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'dateOfBirth'),
              ),
              biologicalSex:
                  BackupJsonHelpers.requireString(row, 'biologicalSex'),
              createdAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'createdAt'),
                ),
              ),
              updatedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'updatedAt'),
                ),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.requireList(
      tables,
      'regulatory_rate_tables',
    )) {
      final effectiveToRaw = row['effectiveTo'];
      await db.into(db.regulatoryRateTables).insert(
            RegulatoryRateTablesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              code: BackupJsonHelpers.requireString(row, 'code'),
              name: BackupJsonHelpers.requireString(row, 'name'),
              authority: BackupJsonHelpers.requireString(row, 'authority'),
              sourceUrl: BackupJsonHelpers.requireString(row, 'sourceUrl'),
              effectiveFrom: DateTime.parse(
                BackupJsonHelpers.requireString(row, 'effectiveFrom'),
              ),
              effectiveTo: Value(
                effectiveToRaw is String
                    ? DateTime.parse(effectiveToRaw)
                    : null,
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.requireList(
      tables,
      'regulatory_rate_values',
    )) {
      await db.into(db.regulatoryRateValues).insert(
            RegulatoryRateValuesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              rateTableId: BackupJsonHelpers.requireInt(row, 'rateTableId'),
              metricKey: BackupJsonHelpers.requireString(row, 'metricKey'),
              metricValue: BackupJsonHelpers.requireDouble(row, 'metricValue'),
            ),
          );
    }

    for (final row in BackupJsonHelpers.requireList(tables, 'app_settings')) {
      await db.into(db.appSettings).insert(
            AppSettingsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              settingKey: BackupJsonHelpers.requireString(row, 'settingKey'),
              settingValue:
                  BackupJsonHelpers.requireString(row, 'settingValue'),
              updatedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'updatedAt'),
                ),
              ),
            ),
          );
    }
  }
}
