import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/database/app_database.dart';
import 'package:retiremate/features/time/data/abs_life_table_repository.dart';
import 'package:retiremate/features/time/domain/actuarial_calculator.dart';
import 'package:retiremate/features/time/domain/bmi_calculator.dart';
import 'package:retiremate/features/time/domain/longevity_factors.dart';

void main() {
  late final dataset = AbsLifeTableRepository.parseJson(
    File('assets/data/abs_life_tables_au.json').readAsStringSync(),
  );

  group('ActuarialCalculator — ABS / AGA ALT 2020-22 Parity', () {
    test('matches published Australian Life Tables e_x within <= 0.1 years across ages 50, 60, 65, 70, 80 for both sexes', () {
      const sampleAges = [50, 60, 65, 70, 80];

      for (final sex in BiologicalSex.values) {
        for (final age in sampleAges) {
          final published = ActuarialCalculator.publishedExpectancyAtAge(
            dataset: dataset,
            sex: sex,
            age: age,
          );
          final computed = ActuarialCalculator.expectedRemainingYears(
            dataset: dataset,
            sex: sex,
            currentAge: age.toDouble(),
          );
          expect(
            (computed - published).abs(),
            lessThanOrEqualTo(0.1),
            reason:
                '${sex.name} age $age: computed=$computed vs published=$published',
          );
        }
      }
    });

    test('computes monotonic survival percentiles (10th through 95th)', () {
      final percentiles = ActuarialCalculator.computePercentiles(
        dataset: dataset,
        sex: BiologicalSex.female,
        currentAge: 65,
      );
      expect(percentiles.map((p) => p.percentile), [10, 25, 50, 75, 90, 95]);

      for (var i = 1; i < percentiles.length; i++) {
        expect(
          percentiles[i].projectedAge,
          greaterThan(percentiles[i - 1].projectedAge),
        );
        expect(
          percentiles[i].survivalChancePct,
          equals(100 - percentiles[i].percentile),
        );
      }

      // Positive lifestyle adjustment shifts 90th percentile age upward; negative shifts downward.
      final healthy = ActuarialCalculator.computePercentiles(
        dataset: dataset,
        sex: BiologicalSex.female,
        currentAge: 65,
        lifestyleAdjustmentYears: 4.0,
      );
      final smoker = ActuarialCalculator.computePercentiles(
        dataset: dataset,
        sex: BiologicalSex.female,
        currentAge: 65,
        lifestyleAdjustmentYears: -6.0,
      );
      expect(healthy[4].projectedAge, greaterThan(percentiles[4].projectedAge));
      expect(smoker[4].projectedAge, lessThan(percentiles[4].projectedAge));
    });

    test('couple joint-survivor probability satisfies S_joint(t) >= max(S_1(t), S_2(t)) at all horizons', () {
      final cases = [
        (65.0, BiologicalSex.female, 65.0, BiologicalSex.male, 0.0, 0.0),
        (60.0, BiologicalSex.male, 57.0, BiologicalSex.female, 3.0, -2.0),
        (75.0, BiologicalSex.female, 80.0, BiologicalSex.male, -1.5, 2.0),
      ];

      for (final c in cases) {
        final curve = ActuarialCalculator.buildCoupleSurvivalCurve(
          dataset: dataset,
          primaryAge: c.$1,
          primarySex: c.$2,
          partnerAge: c.$3,
          partnerSex: c.$4,
          primaryAdjustmentYears: c.$5,
          partnerAdjustmentYears: c.$6,
        );
        expect(curve, isNotEmpty);
        for (final pt in curve) {
          final maxIndividual = pt.primarySurvival > pt.partnerSurvival
              ? pt.primarySurvival
              : pt.partnerSurvival;
          expect(pt.jointSurvival, greaterThanOrEqualTo(maxIndividual - 1e-12));
          expect(pt.jointSurvival, inInclusiveRange(0.0, 1.0));
        }

        final jointPercentiles =
            ActuarialCalculator.computeCoupleJointPercentiles(
          dataset: dataset,
          primaryAge: c.$1,
          primarySex: c.$2,
          partnerAge: c.$3,
          partnerSex: c.$4,
          primaryAdjustmentYears: c.$5,
          partnerAdjustmentYears: c.$6,
        );
        final primaryPercentiles = ActuarialCalculator.computePercentiles(
          dataset: dataset,
          sex: c.$2,
          currentAge: c.$1,
          lifestyleAdjustmentYears: c.$5,
        );
        expect(
          jointPercentiles[4].remainingYears,
          greaterThanOrEqualTo(primaryPercentiles[4].remainingYears),
        );
      }
    });

    test('handles edge ages, tail continuation, and empty table guard', () {
      expect(() => ActuarialCalculator.lxAt(const [], 60), throwsArgumentError);
      final tailLx = ActuarialCalculator.lxAt(dataset.maleEntries, 115.0);
      expect(tailLx, greaterThan(0));
      expect(
        ActuarialCalculator.survivalProbability(
          dataset: dataset,
          sex: BiologicalSex.male,
          currentAge: 65,
          yearsFromNow: 0,
        ),
        1.0,
      );
    });
  });

  group('LongevityFactorCatalogue', () {
    test('evaluates all 9 factors transparently and clamps extreme combinations', () {
      final defaults = LongevityFactorCatalogue.evaluate(
        LongevityFactorCatalogue.defaultSelections(),
      );
      expect(defaults.impacts, hasLength(9));
      expect(defaults.wasClamped, isFalse);

      final maxHealthy = LongevityFactorCatalogue.evaluate(const {
        'exercise': 'vigorous',
        'companionship': 'thriving',
        'diet': 'wholefood',
        'smoking': 'never',
        'alcohol': 'none',
        'bmi': 'healthy',
        'blood_pressure': 'optimal',
        'sleep_stress': 'consistent',
        'family_longevity': 'over_85',
      });
      expect(maxHealthy.rawTotalYears, greaterThan(10.0));
      expect(
        maxHealthy.clampedTotalYears,
        LongevityFactorCatalogue.maxAdjustmentYears,
      );
      expect(maxHealthy.wasClamped, isTrue);

      final maxRisk = LongevityFactorCatalogue.evaluate(const {
        'exercise': 'sedentary',
        'companionship': 'isolated',
        'diet': 'poor',
        'smoking': 'current_heavy',
        'alcohol': 'heavy',
        'bmi': 'obese',
        'blood_pressure': 'uncontrolled',
        'sleep_stress': 'poor',
        'family_longevity': 'under_70',
      });
      expect(maxRisk.rawTotalYears, lessThan(-12.0));
      expect(
        maxRisk.clampedTotalYears,
        LongevityFactorCatalogue.minAdjustmentYears,
      );
      expect(maxRisk.wasClamped, isTrue);

      // Unknown option key falls back safely to factor default.
      final fallback = LongevityFactorCatalogue.evaluate(const {
        'exercise': 'unknown_option',
      });
      expect(
        fallback.impacts.firstWhere((i) => i.factorKey == 'exercise').selectedOptionKey,
        'moderate',
      );
    });
  });

  group('BmiCalculator', () {
    test('computes BMI, classifies all 4 bands, and returns healthy weight range', () {
      final underweight = BmiCalculator.calculate(heightCm: 175, weightKg: 54);
      expect(underweight, isNotNull);
      expect(underweight!.optionKey, 'underweight');

      final healthy = BmiCalculator.calculate(heightCm: 175, weightKg: 70);
      expect(healthy, isNotNull);
      expect(healthy!.bmi, closeTo(22.86, 0.01));
      expect(healthy.optionKey, 'healthy');
      expect(healthy.healthyMinKg, closeTo(56.66, 0.05));
      expect(healthy.healthyMaxKg, closeTo(76.26, 0.05));

      final overweight = BmiCalculator.calculate(heightCm: 175, weightKg: 85);
      expect(overweight!.optionKey, 'overweight');

      final obese = BmiCalculator.calculate(heightCm: 175, weightKg: 100);
      expect(obese!.optionKey, 'obese');
    });

    test('returns null for out-of-range height or weight', () {
      expect(BmiCalculator.calculate(heightCm: 50, weightKg: 70), isNull);
      expect(BmiCalculator.calculate(heightCm: 300, weightKg: 70), isNull);
      expect(BmiCalculator.calculate(heightCm: 175, weightKg: 10), isNull);
      expect(BmiCalculator.calculate(heightCm: 175, weightKg: 400), isNull);
    });
  });
}
