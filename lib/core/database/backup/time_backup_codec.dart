import 'package:drift/drift.dart';

import '../app_database.dart';
import 'backup_codec.dart';

/// Backup codec for Time module tables (`abs_life_tables`,
/// `longevity_assessments`, `longevity_factor_inputs`).
class TimeBackupCodec implements DomainBackupCodec {
  const TimeBackupCodec();

  @override
  Future<void> exportTables(AppDatabase db, Map<String, Object?> target) async {
    final lifeTables = await db.select(db.absLifeTables).get();
    final assessments = await db.select(db.longevityAssessments).get();
    final factorInputs = await db.select(db.longevityFactorInputs).get();

    target['abs_life_tables'] = [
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
    ];
    target['longevity_assessments'] = [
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
    ];
    target['longevity_factor_inputs'] = [
      for (final f in factorInputs)
        {
          'id': f.id,
          'assessmentId': f.assessmentId,
          'factorKey': f.factorKey,
          'selectedOptionKey': f.selectedOptionKey,
          'yearDelta': f.yearDelta,
        },
    ];
  }

  @override
  void validateTables(Map<String, Object?> tables) {
    BackupJsonHelpers.optionalList(tables, 'abs_life_tables');
    BackupJsonHelpers.optionalList(tables, 'longevity_assessments');
    BackupJsonHelpers.optionalList(tables, 'longevity_factor_inputs');
  }

  @override
  Future<void> clearTables(AppDatabase db) async {
    await db.delete(db.longevityFactorInputs).go();
    await db.delete(db.longevityAssessments).go();
    await db.delete(db.absLifeTables).go();
  }

  @override
  Future<void> restoreTables(
    AppDatabase db,
    Map<String, Object?> tables,
  ) async {
    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'abs_life_tables',
    )) {
      await db.into(db.absLifeTables).insert(
            AbsLifeTablesCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              tableVersion:
                  BackupJsonHelpers.requireString(row, 'tableVersion'),
              biologicalSex:
                  BackupJsonHelpers.requireString(row, 'biologicalSex'),
              age: BackupJsonHelpers.requireInt(row, 'age'),
              lx: BackupJsonHelpers.requireDouble(row, 'lx'),
              qx: BackupJsonHelpers.requireDouble(row, 'qx'),
              ex: BackupJsonHelpers.requireDouble(row, 'ex'),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'longevity_assessments',
    )) {
      final memberIdRaw = row['memberId'];
      final customHorizonRaw = row['customHorizonAge'];
      await db.into(db.longevityAssessments).insert(
            LongevityAssessmentsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              memberId: Value(memberIdRaw is int ? memberIdRaw : null),
              label: BackupJsonHelpers.requireString(row, 'label'),
              currentAge: BackupJsonHelpers.requireInt(row, 'currentAge'),
              biologicalSex:
                  BackupJsonHelpers.requireString(row, 'biologicalSex'),
              tableVersion:
                  BackupJsonHelpers.requireString(row, 'tableVersion'),
              baselineExpectancyYears: BackupJsonHelpers.requireDouble(
                row,
                'baselineExpectancyYears',
              ),
              totalAdjustmentYears: BackupJsonHelpers.requireDouble(
                row,
                'totalAdjustmentYears',
              ),
              adjustedExpectancyYears: BackupJsonHelpers.requireDouble(
                row,
                'adjustedExpectancyYears',
              ),
              selectedPercentile:
                  BackupJsonHelpers.requireInt(row, 'selectedPercentile'),
              planningHorizonAge:
                  BackupJsonHelpers.requireDouble(row, 'planningHorizonAge'),
              customHorizonAge: Value(
                customHorizonRaw is num ? customHorizonRaw.toDouble() : null,
              ),
              assessedAt: Value(
                DateTime.parse(
                  BackupJsonHelpers.requireString(row, 'assessedAt'),
                ),
              ),
            ),
          );
    }

    for (final row in BackupJsonHelpers.optionalList(
      tables,
      'longevity_factor_inputs',
    )) {
      await db.into(db.longevityFactorInputs).insert(
            LongevityFactorInputsCompanion.insert(
              id: Value(BackupJsonHelpers.requireInt(row, 'id')),
              assessmentId: BackupJsonHelpers.requireInt(row, 'assessmentId'),
              factorKey: BackupJsonHelpers.requireString(row, 'factorKey'),
              selectedOptionKey:
                  BackupJsonHelpers.requireString(row, 'selectedOptionKey'),
              yearDelta: BackupJsonHelpers.requireDouble(row, 'yearDelta'),
            ),
          );
    }
  }
}
