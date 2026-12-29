import 'package:drift/drift.dart';

part 'app_database.g.dart';

/// Supported household planning structures in Australia.
enum HouseholdType { single, couple }

/// Biological sex options aligned with ABS Australian Life Tables.
enum BiologicalSex { female, male }

/// Australian states and territories.
const List<String> kAustralianStates = [
  'ACT',
  'NSW',
  'NT',
  'QLD',
  'SA',
  'TAS',
  'VIC',
  'WA',
];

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
  IntColumn get householdId => integer().customConstraint(
        'NOT NULL REFERENCES household_profiles(id) ON DELETE CASCADE',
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
  IntColumn get rateTableId => integer().customConstraint(
        'NOT NULL REFERENCES regulatory_rate_tables(id) ON DELETE CASCADE',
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

/// Core 3NF SQLite database for RetireMate, backed by Drift (native SQLite on
/// desktop/mobile and SQLite WASM on Web).
@DriftDatabase(
  tables: [
    HouseholdProfiles,
    Members,
    RegulatoryRateTables,
    RegulatoryRateValues,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Verifies whether SQLite foreign-key enforcement is currently active.
  Future<bool> isForeignKeysEnabled() async {
    final row = await customSelect('PRAGMA foreign_keys').getSingle();
    return row.read<int>('foreign_keys') == 1;
  }

  /// Watches the primary household profile (if created).
  Stream<HouseholdProfileRow?> watchPrimaryHousehold() {
    return (select(householdProfiles)
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(1))
        .watchSingleOrNull();
  }

  /// Fetches the primary household profile once.
  Future<HouseholdProfileRow?> getPrimaryHousehold() {
    return (select(householdProfiles)
          ..orderBy([(t) => OrderingTerm.asc(t.id)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Inserts or updates the primary household profile and returns its ID.
  Future<int> upsertPrimaryHousehold({
    required String name,
    required HouseholdType householdType,
    required String stateTerritory,
    DateTime? now,
  }) async {
    final timestamp = now ?? DateTime.now();
    final existing = await getPrimaryHousehold();
    if (existing == null) {
      return into(householdProfiles).insert(
        HouseholdProfilesCompanion.insert(
          name: name.trim(),
          householdType: householdType.name,
          stateTerritory: stateTerritory,
          createdAt: Value(timestamp),
          updatedAt: Value(timestamp),
        ),
      );
    }
    await (update(householdProfiles)..where((t) => t.id.equals(existing.id)))
        .write(
      HouseholdProfilesCompanion(
        name: Value(name.trim()),
        householdType: Value(householdType.name),
        stateTerritory: Value(stateTerritory),
        updatedAt: Value(timestamp),
      ),
    );
    return existing.id;
  }

  /// Watches members belonging to [householdId], ordered by date of birth.
  Stream<List<MemberRow>> watchMembersForHousehold(int householdId) {
    return (select(members)
          ..where((t) => t.householdId.equals(householdId))
          ..orderBy([(t) => OrderingTerm.asc(t.dateOfBirth)]))
        .watch();
  }

  /// Fetches members belonging to [householdId].
  Future<List<MemberRow>> getMembersForHousehold(int householdId) {
    return (select(members)
          ..where((t) => t.householdId.equals(householdId))
          ..orderBy([(t) => OrderingTerm.asc(t.dateOfBirth)]))
        .get();
  }

  /// Adds a member linked to [householdId].
  Future<int> addMember({
    required int householdId,
    required String name,
    required DateTime dateOfBirth,
    required BiologicalSex biologicalSex,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    return into(members).insert(
      MembersCompanion.insert(
        householdId: householdId,
        name: name.trim(),
        dateOfBirth: dateOfBirth,
        biologicalSex: biologicalSex.name,
        createdAt: Value(timestamp),
        updatedAt: Value(timestamp),
      ),
    );
  }

  /// Deletes a member by surrogate [memberId].
  Future<int> deleteMember(int memberId) {
    return (delete(members)..where((t) => t.id.equals(memberId))).go();
  }

  /// Stores or updates a key-value setting.
  Future<void> setSetting(String key, String value, {DateTime? now}) async {
    final timestamp = now ?? DateTime.now();
    await into(appSettings).insert(
      AppSettingsCompanion.insert(
        settingKey: key,
        settingValue: value,
        updatedAt: Value(timestamp),
      ),
      onConflict: DoUpdate(
        (_) => AppSettingsCompanion(
          settingValue: Value(value),
          updatedAt: Value(timestamp),
        ),
        target: [appSettings.settingKey],
      ),
    );
  }

  /// Reads a setting value by [key], or `null` if absent.
  Future<String?> getSetting(String key) async {
    final row = await (select(appSettings)
          ..where((t) => t.settingKey.equals(key)))
        .getSingleOrNull();
    return row?.settingValue;
  }

  /// Upserts a statutory rate table and replaces its child metric values
  /// atomically inside a transaction.
  Future<int> upsertRegulatorySchedule({
    required String code,
    required String name,
    required String authority,
    required String sourceUrl,
    required DateTime effectiveFrom,
    required Map<String, double> values,
    DateTime? effectiveTo,
  }) {
    return transaction(() async {
      final existing = await (select(regulatoryRateTables)
            ..where(
              (t) =>
                  t.code.equals(code) & t.effectiveFrom.equals(effectiveFrom),
            ))
          .getSingleOrNull();

      final int tableId;
      if (existing == null) {
        tableId = await into(regulatoryRateTables).insert(
          RegulatoryRateTablesCompanion.insert(
            code: code,
            name: name,
            authority: authority,
            sourceUrl: sourceUrl,
            effectiveFrom: effectiveFrom,
            effectiveTo: Value(effectiveTo),
          ),
        );
      } else {
        tableId = existing.id;
        await (update(regulatoryRateTables)
              ..where((t) => t.id.equals(tableId)))
            .write(
          RegulatoryRateTablesCompanion(
            name: Value(name),
            authority: Value(authority),
            sourceUrl: Value(sourceUrl),
            effectiveTo: Value(effectiveTo),
          ),
        );
        await (delete(regulatoryRateValues)
              ..where((t) => t.rateTableId.equals(tableId)))
            .go();
      }

      for (final entry in values.entries) {
        await into(regulatoryRateValues).insert(
          RegulatoryRateValuesCompanion.insert(
            rateTableId: tableId,
            metricKey: entry.key,
            metricValue: entry.value,
          ),
        );
      }
      return tableId;
    });
  }

  /// Returns all stored regulatory rate tables ordered by code and date.
  Future<List<RegulatoryRateTableRow>> getAllRegulatoryRateTables() {
    return (select(regulatoryRateTables)
          ..orderBy([
            (t) => OrderingTerm.asc(t.code),
            (t) => OrderingTerm.desc(t.effectiveFrom),
          ]))
        .get();
  }

  /// Returns metric values for a specific [rateTableId].
  Future<Map<String, double>> getRegulatoryValues(int rateTableId) async {
    final rows = await (select(regulatoryRateValues)
          ..where((t) => t.rateTableId.equals(rateTableId)))
        .get();
    return {for (final row in rows) row.metricKey: row.metricValue};
  }
}
