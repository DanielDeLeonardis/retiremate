import 'dart:math' as math;

import '../../../core/database/app_database.dart';
import 'life_table_models.dart';

/// Standard retirement longevity percentiles surfaced in the Time Module.
const List<int> kStandardPercentiles = [10, 25, 50, 75, 90, 95];

/// Pure deterministic actuarial calculator operating on official Australian
/// Life Tables (`ALT 2020-22` / ABS).
abstract final class ActuarialCalculator {
  /// Returns interpolated `lx` (survivors from radix 100,000) at fractional
  /// [age] using exponential tail continuation beyond the table's final age.
  static double lxAt(List<LifeTableEntry> entries, double age) {
    if (entries.isEmpty) {
      throw ArgumentError('Life table entries must not be empty.');
    }
    final clamped = age < 0 ? 0.0 : age;
    final last = entries.last;
    if (clamped >= last.age) {
      final tailYears = clamped - last.age;
      final terminalSurvival = (1.0 - last.qx).clamp(0.05, 0.99);
      return last.lx * math.pow(terminalSurvival, tailYears);
    }

    final lowerAge = clamped.floor();
    final upperAge = clamped.ceil();
    final lower = entries[lowerAge].lx;
    if (lowerAge == upperAge) {
      return lower;
    }
    final upper = entries[upperAge].lx;
    final fraction = clamped - lowerAge;
    return lower + (upper - lower) * fraction;
  }

  /// Conditional probability of surviving [yearsFromNow] years given alive at
  /// [currentAge], optionally shifted by [lifestyleAdjustmentYears] (positive
  /// years reduce effective mortality age; negative years increase it).
  static double survivalProbability({
    required LifeTableDataset dataset,
    required BiologicalSex sex,
    required double currentAge,
    required double yearsFromNow,
    double lifestyleAdjustmentYears = 0.0,
  }) {
    if (yearsFromNow <= 0) {
      return 1.0;
    }
    final entries = dataset.entriesFor(sex);
    final effectiveAge = (currentAge - lifestyleAdjustmentYears).clamp(
      0.0,
      entries.last.age.toDouble(),
    );
    final baseLx = lxAt(entries, effectiveAge);
    if (baseLx <= 0) {
      return 0.0;
    }
    final futureLx = lxAt(entries, effectiveAge + yearsFromNow);
    return (futureLx / baseLx).clamp(0.0, 1.0);
  }

  /// Computes complete expectation of remaining life ($e_x$) from the survival
  /// curve using the actuarial trapezoidal rule.
  ///
  /// Matches published ABS / AGA $e_x$ values within `<= 0.1` years across
  /// adult ages when [lifestyleAdjustmentYears] is `0.0`.
  static double expectedRemainingYears({
    required LifeTableDataset dataset,
    required BiologicalSex sex,
    required double currentAge,
    double lifestyleAdjustmentYears = 0.0,
  }) {
    const maxHorizon = 120;
    var integral = 0.0;
    var prevS = 1.0;
    for (var t = 1; t <= maxHorizon; t++) {
      final currS = survivalProbability(
        dataset: dataset,
        sex: sex,
        currentAge: currentAge,
        yearsFromNow: t.toDouble(),
        lifestyleAdjustmentYears: lifestyleAdjustmentYears,
      );
      integral += 0.5 * (prevS + currS);
      prevS = currS;
      if (currS < 1e-6) {
        break;
      }
    }
    return integral;
  }

  /// Looks up the official published table $e_x$ at exact integer [age].
  static double publishedExpectancyAtAge({
    required LifeTableDataset dataset,
    required BiologicalSex sex,
    required int age,
  }) {
    final entries = dataset.entriesFor(sex);
    final idx = age.clamp(0, entries.length - 1);
    return entries[idx].ex;
  }

  /// Builds an annual survival probability curve from [currentAge] up to
  /// [maxYears] (or until survival drops below 0.5%).
  static List<SurvivalPoint> buildSurvivalCurve({
    required LifeTableDataset dataset,
    required BiologicalSex sex,
    required double currentAge,
    double lifestyleAdjustmentYears = 0.0,
    int maxYears = 60,
  }) {
    final points = <SurvivalPoint>[];
    for (var t = 0; t <= maxYears; t++) {
      final s = survivalProbability(
        dataset: dataset,
        sex: sex,
        currentAge: currentAge,
        yearsFromNow: t.toDouble(),
        lifestyleAdjustmentYears: lifestyleAdjustmentYears,
      );
      points.add(
        SurvivalPoint(
          yearsFromNow: t,
          age: currentAge + t,
          survivalProbability: s,
        ),
      );
      if (t > 10 && s < 0.005) {
        break;
      }
    }
    return List<SurvivalPoint>.unmodifiable(points);
  }

  /// Computes remaining years and target ages for [percentiles] (default:
  /// 10th, 25th, 50th, 75th, 90th, 95th).
  static List<PercentileProjection> computePercentiles({
    required LifeTableDataset dataset,
    required BiologicalSex sex,
    required double currentAge,
    double lifestyleAdjustmentYears = 0.0,
    List<int> percentiles = kStandardPercentiles,
  }) {
    final curve = buildSurvivalCurve(
      dataset: dataset,
      sex: sex,
      currentAge: currentAge,
      lifestyleAdjustmentYears: lifestyleAdjustmentYears,
      maxYears: 115,
    );
    return [
      for (final p in percentiles)
        _interpolateIndividualPercentile(
          curve: curve,
          currentAge: currentAge,
          percentile: p,
        ),
    ];
  }

  static PercentileProjection _interpolateIndividualPercentile({
    required List<SurvivalPoint> curve,
    required double currentAge,
    required int percentile,
  }) {
    final targetSurvival = (100 - percentile) / 100.0;
    final remaining = _solveYearsForSurvival(
      values: [for (final pt in curve) pt.survivalProbability],
      targetSurvival: targetSurvival,
    );
    return PercentileProjection(
      percentile: percentile,
      survivalChancePct: 100 - percentile,
      remainingYears: remaining,
      projectedAge: currentAge + remaining,
    );
  }

  /// Builds couple joint-survivor probability points where:
  /// `S_joint(t) = 1 - (1 - S_1(t)) * (1 - S_2(t))`.
  static List<CoupleSurvivalPoint> buildCoupleSurvivalCurve({
    required LifeTableDataset dataset,
    required double primaryAge,
    required BiologicalSex primarySex,
    required double partnerAge,
    required BiologicalSex partnerSex,
    double primaryAdjustmentYears = 0.0,
    double partnerAdjustmentYears = 0.0,
    int maxYears = 60,
  }) {
    final points = <CoupleSurvivalPoint>[];
    for (var t = 0; t <= maxYears; t++) {
      final s1 = survivalProbability(
        dataset: dataset,
        sex: primarySex,
        currentAge: primaryAge,
        yearsFromNow: t.toDouble(),
        lifestyleAdjustmentYears: primaryAdjustmentYears,
      );
      final s2 = survivalProbability(
        dataset: dataset,
        sex: partnerSex,
        currentAge: partnerAge,
        yearsFromNow: t.toDouble(),
        lifestyleAdjustmentYears: partnerAdjustmentYears,
      );
      final joint = 1.0 - (1.0 - s1) * (1.0 - s2);
      points.add(
        CoupleSurvivalPoint(
          yearsFromNow: t,
          primaryAge: primaryAge + t,
          partnerAge: partnerAge + t,
          primarySurvival: s1,
          partnerSurvival: s2,
          jointSurvival: joint.clamp(0.0, 1.0),
        ),
      );
      if (t > 10 && joint < 0.005) {
        break;
      }
    }
    return List<CoupleSurvivalPoint>.unmodifiable(points);
  }

  /// Computes couple joint-survivor percentiles (remaining years until joint
  /// probability that at least one partner survives drops to `1 - p/100`).
  static List<PercentileProjection> computeCoupleJointPercentiles({
    required LifeTableDataset dataset,
    required double primaryAge,
    required BiologicalSex primarySex,
    required double partnerAge,
    required BiologicalSex partnerSex,
    double primaryAdjustmentYears = 0.0,
    double partnerAdjustmentYears = 0.0,
    List<int> percentiles = kStandardPercentiles,
  }) {
    final curve = buildCoupleSurvivalCurve(
      dataset: dataset,
      primaryAge: primaryAge,
      primarySex: primarySex,
      partnerAge: partnerAge,
      partnerSex: partnerSex,
      primaryAdjustmentYears: primaryAdjustmentYears,
      partnerAdjustmentYears: partnerAdjustmentYears,
      maxYears: 115,
    );
    final jointValues = [for (final pt in curve) pt.jointSurvival];
    return [
      for (final p in percentiles)
        () {
          final remaining = _solveYearsForSurvival(
            values: jointValues,
            targetSurvival: (100 - p) / 100.0,
          );
          return PercentileProjection(
            percentile: p,
            survivalChancePct: 100 - p,
            remainingYears: remaining,
            projectedAge: primaryAge + remaining,
          );
        }(),
    ];
  }

  static double _solveYearsForSurvival({
    required List<double> values,
    required double targetSurvival,
  }) {
    for (var i = 0; i < values.length - 1; i++) {
      final s0 = values[i];
      final s1 = values[i + 1];
      if (s0 >= targetSurvival && s1 <= targetSurvival) {
        final denom = s0 - s1;
        if (denom <= 1e-12) {
          return i.toDouble();
        }
        return i + (s0 - targetSurvival) / denom;
      }
    }
    return (values.length - 1).toDouble();
  }
}
