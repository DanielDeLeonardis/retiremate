/// Result of computing Body Mass Index (BMI) in metric Australian units
/// (`cm` and `kg`).
class BmiResult {
  const BmiResult({
    required this.bmi,
    required this.optionKey,
    required this.healthyMinKg,
    required this.healthyMaxKg,
  });

  /// Calculated BMI value ($\text{weight}_{\text{kg}} / \text{height}_{\text{m}}^2$).
  final double bmi;

  /// Matching option key in `LongevityFactorCatalogue`'s `bmi` factor
  /// (`underweight`, `healthy`, `overweight`, or `obese`).
  final String optionKey;

  /// Lower bound of the healthy BMI (18.5) weight range in kg for the height.
  final double healthyMinKg;

  /// Upper bound of the healthy BMI (24.9) weight range in kg for the height.
  final double healthyMaxKg;
}

/// Pure metric BMI calculator aligned with Australian Healthdirect / WHO bands.
abstract final class BmiCalculator {
  static const double minHeightCm = 100.0;
  static const double maxHeightCm = 250.0;
  static const double minWeightKg = 25.0;
  static const double maxWeightKg = 300.0;

  /// Computes a [BmiResult] for valid metric [heightCm] and [weightKg], or
  /// returns `null` when either input is outside realistic human bounds.
  static BmiResult? calculate({
    required double heightCm,
    required double weightKg,
  }) {
    if (heightCm < minHeightCm ||
        heightCm > maxHeightCm ||
        weightKg < minWeightKg ||
        weightKg > maxWeightKg) {
      return null;
    }
    final heightM = heightCm / 100.0;
    final heightSquared = heightM * heightM;
    final bmi = weightKg / heightSquared;

    return BmiResult(
      bmi: bmi,
      optionKey: classifyOptionKey(bmi),
      healthyMinKg: 18.5 * heightSquared,
      healthyMaxKg: 24.9 * heightSquared,
    );
  }

  /// Maps a numeric [bmi] to the matching `bmi` longevity factor option key.
  static String classifyOptionKey(double bmi) {
    if (bmi < 18.5) {
      return 'underweight';
    }
    if (bmi < 25.0) {
      return 'healthy';
    }
    if (bmi < 30.0) {
      return 'overweight';
    }
    return 'obese';
  }
}
