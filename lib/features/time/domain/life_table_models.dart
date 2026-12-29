import '../../../core/database/app_database.dart';

/// Single-year actuarial entry from the Australian Life Tables (ABS / AGA).
class LifeTableEntry {
  const LifeTableEntry({
    required this.age,
    required this.lx,
    required this.qx,
    required this.ex,
  });

  final int age;
  final double lx;
  final double qx;
  final double ex;
}

/// Complete versioned Australian Life Table dataset for both sexes.
class LifeTableDataset {
  const LifeTableDataset({
    required this.tableVersion,
    required this.title,
    required this.authority,
    required this.sourceUrl,
    required this.effectiveFrom,
    required this.maleEntries,
    required this.femaleEntries,
  });

  final String tableVersion;
  final String title;
  final String authority;
  final String sourceUrl;
  final DateTime effectiveFrom;
  final List<LifeTableEntry> maleEntries;
  final List<LifeTableEntry> femaleEntries;

  /// Returns ordered age entries for [sex].
  List<LifeTableEntry> entriesFor(BiologicalSex sex) {
    return sex == BiologicalSex.male ? maleEntries : femaleEntries;
  }
}

/// A point on an individual survival probability curve.
class SurvivalPoint {
  const SurvivalPoint({
    required this.yearsFromNow,
    required this.age,
    required this.survivalProbability,
  });

  final int yearsFromNow;
  final double age;
  final double survivalProbability;
}

/// Projected remaining years and target age for a specific longevity
/// percentile (e.g. 90th percentile = 10% survival probability remaining).
class PercentileProjection {
  const PercentileProjection({
    required this.percentile,
    required this.survivalChancePct,
    required this.remainingYears,
    required this.projectedAge,
  });

  /// Planning percentile (e.g. 10, 25, 50, 75, 90, 95).
  final int percentile;

  /// Probability (%) of surviving past [projectedAge] (`100 - percentile`).
  final int survivalChancePct;

  final double remainingYears;
  final double projectedAge;
}

/// Couple joint-survivor probability at a future offset [yearsFromNow].
class CoupleSurvivalPoint {
  const CoupleSurvivalPoint({
    required this.yearsFromNow,
    required this.primaryAge,
    required this.partnerAge,
    required this.primarySurvival,
    required this.partnerSurvival,
    required this.jointSurvival,
  });

  final int yearsFromNow;
  final double primaryAge;
  final double partnerAge;
  final double primarySurvival;
  final double partnerSurvival;

  /// Probability that at least one partner is still alive at [yearsFromNow].
  final double jointSurvival;
}

/// Published planning horizon consumed by the Dashboard and downstream
/// Cash Flow Simulator (Sub-Phase 1.10).
class PlanningHorizon {
  const PlanningHorizon({
    required this.isCouple,
    required this.selectedPercentile,
    required this.primaryCurrentAge,
    required this.primaryTargetAge,
    required this.effectiveHorizonAge,
    required this.effectiveRemainingYears,
    this.partnerCurrentAge,
    this.partnerTargetAge,
    this.customOverrideAge,
  });

  final bool isCouple;
  final int selectedPercentile;
  final int primaryCurrentAge;
  final double primaryTargetAge;
  final int? partnerCurrentAge;
  final double? partnerTargetAge;
  final double? customOverrideAge;

  /// Target age (for primary person's timeline) used for retirement modelling.
  final double effectiveHorizonAge;

  /// Planning duration in years from today.
  final double effectiveRemainingYears;
}
