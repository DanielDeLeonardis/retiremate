import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

/// Exception thrown when a backup payload is malformed or incompatible.
class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// Platform-independent JSON backup & restore service for [AppDatabase].
///
/// Works identically across Windows, Android, iOS, macOS, Linux, and Web
/// (Drift SQLite WASM) while preserving 3NF foreign-key integrity.
class DatabaseBackupService {
  const DatabaseBackupService(this._db);

  static const int currentBackupVersion = 3;

  final AppDatabase _db;

  /// Exports all persisted tables into a deterministic, pretty-printed JSON
  /// snapshot.
  Future<String> exportToJson({DateTime? exportedAt}) async {
    final households = await _db.select(_db.householdProfiles).get();
    final members = await _db.select(_db.members).get();
    final rateTables = await _db.select(_db.regulatoryRateTables).get();
    final rateValues = await _db.select(_db.regulatoryRateValues).get();
    final settings = await _db.select(_db.appSettings).get();
    final lifeTables = await _db.select(_db.absLifeTables).get();
    final assessments = await _db.select(_db.longevityAssessments).get();
    final factorInputs = await _db.select(_db.longevityFactorInputs).get();

    final payload = <String, Object?>{
      'backupVersion': currentBackupVersion,
      'schemaVersion': _db.schemaVersion,
      'exportedAt': (exportedAt ?? DateTime.now().toUtc()).toIso8601String(),
      'tables': <String, Object?>{
        'household_profiles': [
          for (final h in households)
            {
              'id': h.id,
              'name': h.name,
              'householdType': h.householdType,
              'stateTerritory': h.stateTerritory,
              'createdAt': h.createdAt.toUtc().toIso8601String(),
              'updatedAt': h.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'members': [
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
        ],
        'regulatory_rate_tables': [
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
        ],
        'regulatory_rate_values': [
          for (final v in rateValues)
            {
              'id': v.id,
              'rateTableId': v.rateTableId,
              'metricKey': v.metricKey,
              'metricValue': v.metricValue,
            },
        ],
        'app_settings': [
          for (final s in settings)
            {
              'id': s.id,
              'settingKey': s.settingKey,
              'settingValue': s.settingValue,
              'updatedAt': s.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'abs_life_tables': [
          for (final l in lifeTables)
            {
              'id': l.id,
              'tableVersion': l.tableVersion,
              'biologicalSex': l.biologicalSex,
              'age': l.age,
              'lx': l.lx,
              'qx': l.qx,
              'ex': l.ex,
            },
        ],
        'longevity_assessments': [
          for (final a in assessments)
            {
              'id': a.id,
              'memberId': a.memberId,
              'label': a.label,
              'currentAge': a.currentAge,
              'biologicalSex': a.biologicalSex,
              'tableVersion': a.tableVersion,
              'baselineExpectancyYears': a.baselineExpectancyYears,
              'totalAdjustmentYears': a.totalAdjustmentYears,
              'adjustedExpectancyYears': a.adjustedExpectancyYears,
              'selectedPercentile': a.selectedPercentile,
              'planningHorizonAge': a.planningHorizonAge,
              'customHorizonAge': a.customHorizonAge,
              'assessedAt': a.assessedAt.toUtc().toIso8601String(),
            },
        ],
        'longevity_factor_inputs': [
          for (final f in factorInputs)
            {
              'id': f.id,
              'assessmentId': f.assessmentId,
              'factorKey': f.factorKey,
              'selectedOptionKey': f.selectedOptionKey,
              'yearDelta': f.yearDelta,
            },
        ],
      },
    };

    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Validates and restores a JSON snapshot (v1, v2, or v3) atomically inside a
  /// single SQLite transaction.
  Future<void> restoreFromJson(String rawJson) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawJson);
    } on FormatException catch (e) {
      throw BackupFormatException('Invalid JSON syntax: ${e.message}');
    }

    if (decoded is! Map<String, Object?>) {
      throw const BackupFormatException('Backup root must be a JSON object.');
    }

    final version = decoded['backupVersion'];
    if (version is! int || version > currentBackupVersion || version < 1) {
      throw BackupFormatException(
        'Unsupported backupVersion "$version" (expected 1..$currentBackupVersion).',
      );
    }

    final tables = decoded['tables'];
    if (tables is! Map<String, Object?>) {
      throw const BackupFormatException('Missing "tables" object in backup.');
    }

    final households = _requireList(tables, 'household_profiles');
    final members = _requireList(tables, 'members');
    final rateTables = _requireList(tables, 'regulatory_rate_tables');
    final rateValues = _requireList(tables, 'regulatory_rate_values');
    final settings = _requireList(tables, 'app_settings');
    final lifeTables = _optionalList(tables, 'abs_life_tables');
    final assessments = _optionalList(tables, 'longevity_assessments');
    final factorInputs = _optionalList(tables, 'longevity_factor_inputs');

    await _db.transaction(() async {
      // Delete children before parents to honour FK constraints.
      await _db.delete(_db.longevityFactorInputs).go();
      await _db.delete(_db.longevityAssessments).go();
      await _db.delete(_db.absLifeTables).go();
      await _db.delete(_db.members).go();
      await _db.delete(_db.householdProfiles).go();
      await _db.delete(_db.regulatoryRateValues).go();
      await _db.delete(_db.regulatoryRateTables).go();
      await _db.delete(_db.appSettings).go();

      for (final row in households) {
        await _db.into(_db.householdProfiles).insert(
              HouseholdProfilesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                name: _requireString(row, 'name'),
                householdType: _requireString(row, 'householdType'),
                stateTerritory: _requireString(row, 'stateTerritory'),
                createdAt:
                    Value(DateTime.parse(_requireString(row, 'createdAt'))),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in members) {
        await _db.into(_db.members).insert(
              MembersCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                householdId: _requireInt(row, 'householdId'),
                name: _requireString(row, 'name'),
                dateOfBirth: DateTime.parse(_requireString(row, 'dateOfBirth')),
                biologicalSex: _requireString(row, 'biologicalSex'),
                createdAt:
                    Value(DateTime.parse(_requireString(row, 'createdAt'))),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in rateTables) {
        final effectiveToRaw = row['effectiveTo'];
        await _db.into(_db.regulatoryRateTables).insert(
              RegulatoryRateTablesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                code: _requireString(row, 'code'),
                name: _requireString(row, 'name'),
                authority: _requireString(row, 'authority'),
                sourceUrl: _requireString(row, 'sourceUrl'),
                effectiveFrom:
                    DateTime.parse(_requireString(row, 'effectiveFrom')),
                effectiveTo: Value(
                  effectiveToRaw is String
                      ? DateTime.parse(effectiveToRaw)
                      : null,
                ),
              ),
            );
      }

      for (final row in rateValues) {
        await _db.into(_db.regulatoryRateValues).insert(
              RegulatoryRateValuesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                rateTableId: _requireInt(row, 'rateTableId'),
                metricKey: _requireString(row, 'metricKey'),
                metricValue: _requireDouble(row, 'metricValue'),
              ),
            );
      }

      for (final row in settings) {
        await _db.into(_db.appSettings).insert(
              AppSettingsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                settingKey: _requireString(row, 'settingKey'),
                settingValue: _requireString(row, 'settingValue'),
                updatedAt:
                    Value(DateTime.parse(_requireString(row, 'updatedAt'))),
              ),
            );
      }

      for (final row in lifeTables) {
        await _db.into(_db.absLifeTables).insert(
              AbsLifeTablesCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                tableVersion: _requireString(row, 'tableVersion'),
                biologicalSex: _requireString(row, 'biologicalSex'),
                age: _requireInt(row, 'age'),
                lx: _requireDouble(row, 'lx'),
                qx: _requireDouble(row, 'qx'),
                ex: _requireDouble(row, 'ex'),
              ),
            );
      }

      for (final row in assessments) {
        final memberIdRaw = row['memberId'];
        final customHorizonRaw = row['customHorizonAge'];
        await _db.into(_db.longevityAssessments).insert(
              LongevityAssessmentsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                memberId: Value(memberIdRaw is int ? memberIdRaw : null),
                label: _requireString(row, 'label'),
                currentAge: _requireInt(row, 'currentAge'),
                biologicalSex: _requireString(row, 'biologicalSex'),
                tableVersion: _requireString(row, 'tableVersion'),
                baselineExpectancyYears:
                    _requireDouble(row, 'baselineExpectancyYears'),
                totalAdjustmentYears:
                    _requireDouble(row, 'totalAdjustmentYears'),
                adjustedExpectancyYears:
                    _requireDouble(row, 'adjustedExpectancyYears'),
                selectedPercentile: _requireInt(row, 'selectedPercentile'),
                planningHorizonAge: _requireDouble(row, 'planningHorizonAge'),
                customHorizonAge: Value(
                  customHorizonRaw is num ? customHorizonRaw.toDouble() : null,
                ),
                assessedAt:
                    Value(DateTime.parse(_requireString(row, 'assessedAt'))),
              ),
            );
      }

      for (final row in factorInputs) {
        await _db.into(_db.longevityFactorInputs).insert(
              LongevityFactorInputsCompanion.insert(
                id: Value(_requireInt(row, 'id')),
                assessmentId: _requireInt(row, 'assessmentId'),
                factorKey: _requireString(row, 'factorKey'),
                selectedOptionKey: _requireString(row, 'selectedOptionKey'),
                yearDelta: _requireDouble(row, 'yearDelta'),
              ),
            );
      }
    });
  }

  List<Map<String, Object?>> _requireList(
    Map<String, Object?> parent,
    String key,
  ) {
    final value = parent[key];
    if (value is! List<Object?>) {
      throw BackupFormatException('Missing table list "$key".');
    }
    return [
      for (final item in value)
        if (item is Map<String, Object?>)
          item
        else
          throw BackupFormatException('Invalid row entry in table "$key".'),
    ];
  }

  List<Map<String, Object?>> _optionalList(
    Map<String, Object?> parent,
    String key,
  ) {
    if (!parent.containsKey(key)) {
      return const [];
    }
    return _requireList(parent, key);
  }

  int _requireInt(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is int) {
      return value;
    }
    throw BackupFormatException('Expected integer for "$key".');
  }

  String _requireString(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is String) {
      return value;
    }
    throw BackupFormatException('Expected string for "$key".');
  }

  double _requireDouble(Map<String, Object?> row, String key) {
    final value = row[key];
    if (value is num) {
      return value.toDouble();
    }
    throw BackupFormatException('Expected number for "$key".');
  }
}
