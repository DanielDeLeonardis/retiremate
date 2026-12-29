import 'package:drift/drift.dart';

/// Core 3NF household, regulatory rate, and application settings tables.
@DataClassName('HouseholdProfileRow')
class HouseholdProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  TextColumn get householdType => text().withLength(min: 1, max: 20)();
  TextColumn get stateTerritory => text().withLength(min: 2, max: 5)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('MemberRow')
class Members extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get householdId => integer().references(
        HouseholdProfiles,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get name => text().withLength(min: 1, max: 120)();
  DateTimeColumn get dateOfBirth => dateTime()();
  TextColumn get biologicalSex => text().withLength(min: 1, max: 16)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('RegulatoryRateTableRow')
class RegulatoryRateTables extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().withLength(min: 1, max: 80)();
  TextColumn get name => text().withLength(min: 1, max: 180)();
  TextColumn get authority => text().withLength(min: 1, max: 120)();
  TextColumn get sourceUrl => text().withLength(min: 1, max: 500)();
  DateTimeColumn get effectiveFrom => dateTime()();
  DateTimeColumn get effectiveTo => dateTime().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {code, effectiveFrom},
      ];
}

@DataClassName('RegulatoryRateValueRow')
class RegulatoryRateValues extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get rateTableId => integer().references(
        RegulatoryRateTables,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get metricKey => text().withLength(min: 1, max: 120)();
  RealColumn get metricValue => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {rateTableId, metricKey},
      ];
}

@DataClassName('AppSettingRow')
class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get settingKey => text().withLength(min: 1, max: 120).unique()();
  TextColumn get settingValue => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
