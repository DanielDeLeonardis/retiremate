/// A selectable option for a personalised longevity factor.
class LongevityFactorOption {
  const LongevityFactorOption({
    required this.key,
    required this.yearDelta,
  });

  final String key;
  final double yearDelta;
}

/// Evidence-informed lifestyle or health factor contributing to personalised
/// longevity adjustments (`FR-TIME-02`).
class LongevityFactorDefinition {
  const LongevityFactorDefinition({
    required this.key,
    required this.defaultOptionKey,
    required this.options,
  });

  final String key;
  final String defaultOptionKey;
  final List<LongevityFactorOption> options;

  LongevityFactorOption optionByKey(String optionKey) {
    for (final opt in options) {
      if (opt.key == optionKey) {
        return opt;
      }
    }
    return options.firstWhere((o) => o.key == defaultOptionKey);
  }
}

/// Transparent factor-by-factor contribution to personalised expectancy.
class LongevityFactorImpact {
  const LongevityFactorImpact({
    required this.factorKey,
    required this.selectedOptionKey,
    required this.yearDelta,
  });

  final String factorKey;
  final String selectedOptionKey;
  final double yearDelta;
}

/// Aggregated result of evaluating all personalised longevity factors.
class LongevityAdjustmentResult {
  const LongevityAdjustmentResult({
    required this.rawTotalYears,
    required this.clampedTotalYears,
    required this.impacts,
  });

  final double rawTotalYears;
  final double clampedTotalYears;
  final List<LongevityFactorImpact> impacts;

  bool get wasClamped => (rawTotalYears - clampedTotalYears).abs() > 1e-9;
}

/// Catalogue and deterministic evaluator for the 9 personalised longevity
/// factors defined in `FR-TIME-02`.
abstract final class LongevityFactorCatalogue {
  static const double minAdjustmentYears = -12.0;
  static const double maxAdjustmentYears = 10.0;

  static const List<LongevityFactorDefinition> factors = [
    LongevityFactorDefinition(
      key: 'exercise',
      defaultOptionKey: 'moderate',
      options: [
        LongevityFactorOption(key: 'sedentary', yearDelta: -2.5),
        LongevityFactorOption(key: 'light', yearDelta: -0.5),
        LongevityFactorOption(key: 'moderate', yearDelta: 1.5),
        LongevityFactorOption(key: 'vigorous', yearDelta: 3.0),
      ],
    ),
    LongevityFactorDefinition(
      key: 'companionship',
      defaultOptionKey: 'strong',
      options: [
        LongevityFactorOption(key: 'isolated', yearDelta: -2.5),
        LongevityFactorOption(key: 'limited', yearDelta: -0.5),
        LongevityFactorOption(key: 'strong', yearDelta: 1.5),
        LongevityFactorOption(key: 'thriving', yearDelta: 2.5),
      ],
    ),
    LongevityFactorDefinition(
      key: 'diet',
      defaultOptionKey: 'balanced',
      options: [
        LongevityFactorOption(key: 'poor', yearDelta: -2.0),
        LongevityFactorOption(key: 'average', yearDelta: 0.0),
        LongevityFactorOption(key: 'balanced', yearDelta: 1.5),
        LongevityFactorOption(key: 'wholefood', yearDelta: 2.5),
      ],
    ),
    LongevityFactorDefinition(
      key: 'smoking',
      defaultOptionKey: 'never',
      options: [
        LongevityFactorOption(key: 'current_heavy', yearDelta: -7.0),
        LongevityFactorOption(key: 'current_light', yearDelta: -4.5),
        LongevityFactorOption(key: 'former_recent', yearDelta: -1.5),
        LongevityFactorOption(key: 'former_long', yearDelta: -0.5),
        LongevityFactorOption(key: 'never', yearDelta: 1.0),
      ],
    ),
    LongevityFactorDefinition(
      key: 'alcohol',
      defaultOptionKey: 'guidelines',
      options: [
        LongevityFactorOption(key: 'heavy', yearDelta: -3.0),
        LongevityFactorOption(key: 'above_guidelines', yearDelta: -1.0),
        LongevityFactorOption(key: 'guidelines', yearDelta: 0.5),
        LongevityFactorOption(key: 'none', yearDelta: 0.5),
      ],
    ),
    LongevityFactorDefinition(
      key: 'bmi',
      defaultOptionKey: 'healthy',
      options: [
        LongevityFactorOption(key: 'obese', yearDelta: -2.5),
        LongevityFactorOption(key: 'overweight', yearDelta: -0.5),
        LongevityFactorOption(key: 'healthy', yearDelta: 1.0),
        LongevityFactorOption(key: 'underweight', yearDelta: -1.0),
      ],
    ),
    LongevityFactorDefinition(
      key: 'blood_pressure',
      defaultOptionKey: 'optimal',
      options: [
        LongevityFactorOption(key: 'uncontrolled', yearDelta: -3.0),
        LongevityFactorOption(key: 'managed', yearDelta: -0.5),
        LongevityFactorOption(key: 'optimal', yearDelta: 1.5),
      ],
    ),
    LongevityFactorDefinition(
      key: 'sleep_stress',
      defaultOptionKey: 'consistent',
      options: [
        LongevityFactorOption(key: 'poor', yearDelta: -2.0),
        LongevityFactorOption(key: 'variable', yearDelta: -0.5),
        LongevityFactorOption(key: 'consistent', yearDelta: 1.0),
      ],
    ),
    LongevityFactorDefinition(
      key: 'family_longevity',
      defaultOptionKey: 'average',
      options: [
        LongevityFactorOption(key: 'under_70', yearDelta: -1.5),
        LongevityFactorOption(key: 'average', yearDelta: 0.0),
        LongevityFactorOption(key: 'over_85', yearDelta: 2.0),
      ],
    ),
  ];

  /// Default neutral/moderate factor selections.
  static Map<String, String> defaultSelections() {
    return {for (final f in factors) f.key: f.defaultOptionKey};
  }

  /// Evaluates [selections] into transparent per-factor deltas and clamped
  /// total years adjustment.
  static LongevityAdjustmentResult evaluate(Map<String, String> selections) {
    final impacts = <LongevityFactorImpact>[];
    var total = 0.0;

    for (final factor in factors) {
      final selectedKey = selections[factor.key] ?? factor.defaultOptionKey;
      final option = factor.optionByKey(selectedKey);
      total += option.yearDelta;
      impacts.add(
        LongevityFactorImpact(
          factorKey: factor.key,
          selectedOptionKey: option.key,
          yearDelta: option.yearDelta,
        ),
      );
    }

    final clamped = total.clamp(minAdjustmentYears, maxAdjustmentYears);
    return LongevityAdjustmentResult(
      rawTotalYears: total,
      clampedTotalYears: clamped,
      impacts: List<LongevityFactorImpact>.unmodifiable(impacts),
    );
  }
}
