import 'package:drift/drift.dart';

import 'core_tables.dart';

/// Time Module 3NF tables: Australian Life Tables and personalised longevity
/// assessment snapshots.
@DataClassName('AbsLifeTableRow')
class AbsLifeTables extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tableVersion => text().withLength(min: 1, max: 40)();
  TextColumn get biologicalSex => text().withLength(min: 1, max: 16)();
  IntColumn get age => integer()();
  RealColumn get lx => real()();
  RealColumn get qx => real()();
  RealColumn get ex => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {tableVersion, biologicalSex, age},
      ];
}

@DataClassName('LongevityAssessmentRow')
class LongevityAssessments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get memberId => integer().nullable().references(
        Members,
        #id,
        onDelete: KeyAction.setNull,
      )();
  TextColumn get label => text().withLength(min: 1, max: 120)();
  IntColumn get currentAge => integer()();
  TextColumn get biologicalSex => text().withLength(min: 1, max: 16)();
  TextColumn get tableVersion => text().withLength(min: 1, max: 40)();
  RealColumn get baselineExpectancyYears => real()();
  RealColumn get totalAdjustmentYears => real()();
  RealColumn get adjustedExpectancyYears => real()();
  IntColumn get selectedPercentile => integer()();
  RealColumn get planningHorizonAge => real()();
  RealColumn get customHorizonAge => real().nullable()();
  DateTimeColumn get assessedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('LongevityFactorInputRow')
class LongevityFactorInputs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get assessmentId => integer().references(
        LongevityAssessments,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get factorKey => text().withLength(min: 1, max: 60)();
  TextColumn get selectedOptionKey => text().withLength(min: 1, max: 60)();
  RealColumn get yearDelta => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {assessmentId, factorKey},
      ];
}
