import 'package:drift/drift.dart';

import '../../features/electricity/data/electricity_dao.dart';
import '../../features/income_expense/data/income_expense_dao.dart';
import '../../features/superannuation/data/superannuation_dao.dart';
import 'tables/core_tables.dart';
import 'tables/electricity_tables.dart';
import 'tables/income_expense_tables.dart';
import 'tables/superannuation_tables.dart';
import 'tables/time_tables.dart';

export 'tables/core_tables.dart';
export 'tables/electricity_tables.dart';
export 'tables/income_expense_tables.dart';
export 'tables/superannuation_tables.dart';
export 'tables/time_tables.dart';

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

/// Core 3NF SQLite database for RetireMate, backed by Drift (native SQLite on
/// desktop/mobile and SQLite WASM on Web).
@DriftDatabase(
  tables: [
    HouseholdProfiles,
    Members,
    RegulatoryRateTables,
    RegulatoryRateValues,
    AppSettings,
    AbsLifeTables,
    LongevityAssessments,
    LongevityFactorInputs,
    Accounts,
    Suppliers,
    Providers,
    Services,
    ProcessingPeriods,
    DropTransactionRules,
    TransactionMappingRules,
    TransactionSplitRules,
    TransactionSplitLines,
    StagedRawTransactions,
    StagedTransactions,
    Transactions,
    ElectricityBills,
    ElectricityBillPeriods,
    SuperAccounts,
    SuperInvestmentAllocations,
    SuperDeathNominations,
    SuperNominationBeneficiaries,
    SuperStatements,
  ],
  daos: [IncomeExpenseDao, ElectricityDao, SuperannuationDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(absLifeTables);
            await m.createTable(longevityAssessments);
            await m.createTable(longevityFactorInputs);
          } else if (from < 3) {
            await m.addColumn(
              longevityAssessments,
              longevityAssessments.customHorizonAge,
            );
          }
          if (from < 4) {
            await m.createTable(accounts);
            await m.createTable(suppliers);
            await m.createTable(providers);
            await m.createTable(services);
            await m.createTable(processingPeriods);
            await m.createTable(dropTransactionRules);
            await m.createTable(transactionMappingRules);
            await m.createTable(transactionSplitRules);
            await m.createTable(transactionSplitLines);
            await m.createTable(stagedRawTransactions);
            await m.createTable(stagedTransactions);
            await m.createTable(transactions);
          } else if (from < 5) {
            await m.addColumn(services, services.isCash);
          }
          if (from < 6) {
            await m.createTable(electricityBills);
            await m.createTable(electricityBillPeriods);
          }
          if (from < 7) {
            await m.createTable(superAccounts);
            await m.createTable(superInvestmentAllocations);
            await m.createTable(superDeathNominations);
            await m.createTable(superNominationBeneficiaries);
            await m.createTable(superStatements);
          }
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

  /// Updates an existing household member in place.
  Future<int> updateMember({
    required int memberId,
    required String name,
    required DateTime dateOfBirth,
    required BiologicalSex biologicalSex,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now();
    return (update(members)..where((t) => t.id.equals(memberId))).write(
      MembersCompanion(
        name: Value(name.trim()),
        dateOfBirth: Value(dateOfBirth),
        biologicalSex: Value(biologicalSex.name),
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

  /// Watches a setting value by [key], emitting `null` when absent.
  Stream<String?> watchSetting(String key) {
    return (select(appSettings)..where((t) => t.settingKey.equals(key)))
        .watchSingleOrNull()
        .map((row) => row?.settingValue);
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

  /// Idempotently seeds or refreshes an ABS life table version.
  Future<void> upsertAbsLifeTableRows(
    List<AbsLifeTablesCompanion> rows,
  ) async {
    if (rows.isEmpty) {
      return;
    }
    await batch((b) {
      b.insertAllOnConflictUpdate(absLifeTables, rows);
    });
  }

  /// Returns all ABS life table rows for [tableVersion] and [biologicalSex].
  Future<List<AbsLifeTableRow>> getAbsLifeTableRows({
    required String tableVersion,
    required BiologicalSex biologicalSex,
  }) {
    return (select(absLifeTables)
          ..where(
            (t) =>
                t.tableVersion.equals(tableVersion) &
                t.biologicalSex.equals(biologicalSex.name),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.age)]))
        .get();
  }

  /// Saves a personalised longevity assessment snapshot and its child factor
  /// inputs atomically.
  Future<int> saveLongevityAssessment({
    required String label,
    required int currentAge,
    required BiologicalSex biologicalSex,
    required String tableVersion,
    required double baselineExpectancyYears,
    required double totalAdjustmentYears,
    required double adjustedExpectancyYears,
    required int selectedPercentile,
    required double planningHorizonAge,
    required List<({String factorKey, String optionKey, double yearDelta})>
        factors,
    double? customHorizonAge,
    int? memberId,
    DateTime? assessedAt,
  }) {
    final timestamp = assessedAt ?? DateTime.now();
    return transaction(() async {
      final assessmentId = await into(longevityAssessments).insert(
        LongevityAssessmentsCompanion.insert(
          memberId: Value(memberId),
          label: label.trim(),
          currentAge: currentAge,
          biologicalSex: biologicalSex.name,
          tableVersion: tableVersion,
          baselineExpectancyYears: baselineExpectancyYears,
          totalAdjustmentYears: totalAdjustmentYears,
          adjustedExpectancyYears: adjustedExpectancyYears,
          selectedPercentile: selectedPercentile,
          planningHorizonAge: planningHorizonAge,
          customHorizonAge: Value(customHorizonAge),
          assessedAt: Value(timestamp),
        ),
      );
      for (final f in factors) {
        await into(longevityFactorInputs).insert(
          LongevityFactorInputsCompanion.insert(
            assessmentId: assessmentId,
            factorKey: f.factorKey,
            selectedOptionKey: f.optionKey,
            yearDelta: f.yearDelta,
          ),
        );
      }
      return assessmentId;
    });
  }

  /// Watches saved longevity assessments ordered newest first.
  Stream<List<LongevityAssessmentRow>> watchLongevityAssessments() {
    return (select(longevityAssessments)
          ..orderBy([
            (t) => OrderingTerm.desc(t.assessedAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
        .watch();
  }

  /// Fetches saved factor inputs for a specific [assessmentId].
  Future<List<LongevityFactorInputRow>> getLongevityFactorInputs(
    int assessmentId,
  ) {
    return (select(longevityFactorInputs)
          ..where((t) => t.assessmentId.equals(assessmentId))
          ..orderBy([(t) => OrderingTerm.asc(t.factorKey)]))
        .get();
  }

  /// Deletes a saved longevity assessment (cascading to its factor inputs).
  Future<int> deleteLongevityAssessment(int assessmentId) {
    return (delete(longevityAssessments)
          ..where((t) => t.id.equals(assessmentId)))
        .go();
  }
}
