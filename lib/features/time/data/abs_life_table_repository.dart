import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../core/database/app_database.dart';
import '../domain/life_table_models.dart';

/// Repository loading official Australian Life Tables (`assets/data/abs_life_tables_au.json`),
/// seeding them idempotently into Drift `abs_life_tables`, and persisting
/// personalised longevity assessment snapshots.
class AbsLifeTableRepository {
  AbsLifeTableRepository({
    required AppDatabase database,
    AssetBundle? bundle,
    this.assetPath = 'assets/data/abs_life_tables_au.json',
  })  : _db = database,
        _bundle = bundle ?? rootBundle;

  final AppDatabase _db;
  final AssetBundle _bundle;
  final String assetPath;

  LifeTableDataset? _cached;

  /// Parses an Australian Life Table JSON asset directly into a
  /// [LifeTableDataset].
  static LifeTableDataset parseJson(String rawJson) {
    final decoded = jsonDecode(rawJson) as Map<String, Object?>;

    List<LifeTableEntry> parseList(String key) {
      final rawList = decoded[key]! as List<Object?>;
      return List<LifeTableEntry>.unmodifiable([
        for (final item in rawList)
          () {
            final map = item! as Map<String, Object?>;
            return LifeTableEntry(
              age: (map['age']! as num).toInt(),
              lx: (map['lx']! as num).toDouble(),
              qx: (map['qx']! as num).toDouble(),
              ex: (map['ex']! as num).toDouble(),
            );
          }(),
      ]);
    }

    return LifeTableDataset(
      tableVersion: decoded['tableVersion']! as String,
      title: decoded['title']! as String,
      authority: decoded['authority']! as String,
      sourceUrl: decoded['sourceUrl']! as String,
      effectiveFrom: DateTime.parse(decoded['effectiveFrom']! as String),
      maleEntries: parseList('male'),
      femaleEntries: parseList('female'),
    );
  }

  /// Loads the bundled Australian Life Tables and ensures they are seeded into
  /// Drift's `abs_life_tables` table.
  Future<LifeTableDataset> loadAndSeedDataset() async {
    if (_cached != null) {
      return _cached!;
    }
    final raw = await _bundle.loadString(assetPath);
    final dataset = parseJson(raw);

    final existingMale = await _db.getAbsLifeTableRows(
      tableVersion: dataset.tableVersion,
      biologicalSex: BiologicalSex.male,
    );
    if (existingMale.length != dataset.maleEntries.length) {
      final companions = <AbsLifeTablesCompanion>[
        for (final e in dataset.maleEntries)
          AbsLifeTablesCompanion.insert(
            tableVersion: dataset.tableVersion,
            biologicalSex: BiologicalSex.male.name,
            age: e.age,
            lx: e.lx,
            qx: e.qx,
            ex: e.ex,
          ),
        for (final e in dataset.femaleEntries)
          AbsLifeTablesCompanion.insert(
            tableVersion: dataset.tableVersion,
            biologicalSex: BiologicalSex.female.name,
            age: e.age,
            lx: e.lx,
            qx: e.qx,
            ex: e.ex,
          ),
      ];
      await _db.upsertAbsLifeTableRows(companions);
    }

    _cached = dataset;
    return dataset;
  }

  /// Persists a personalised longevity assessment snapshot with factor deltas.
  Future<int> saveAssessment({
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
    return _db.saveLongevityAssessment(
      label: label,
      currentAge: currentAge,
      biologicalSex: biologicalSex,
      tableVersion: tableVersion,
      baselineExpectancyYears: baselineExpectancyYears,
      totalAdjustmentYears: totalAdjustmentYears,
      adjustedExpectancyYears: adjustedExpectancyYears,
      selectedPercentile: selectedPercentile,
      planningHorizonAge: planningHorizonAge,
      factors: factors,
      customHorizonAge: customHorizonAge,
      memberId: memberId,
      assessedAt: assessedAt,
    );
  }

  /// Watches saved longevity assessments ordered newest first.
  Stream<List<LongevityAssessmentRow>> watchAssessments() {
    return _db.watchLongevityAssessments();
  }

  /// Loads persisted factor deltas for [assessmentId].
  Future<List<LongevityFactorInputRow>> getFactorInputs(int assessmentId) {
    return _db.getLongevityFactorInputs(assessmentId);
  }

  /// Deletes a saved assessment snapshot.
  Future<int> deleteAssessment(int assessmentId) {
    return _db.deleteLongevityAssessment(assessmentId);
  }
}
