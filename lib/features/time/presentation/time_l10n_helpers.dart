import '../../../l10n/generated/app_localizations.dart';

/// Maps longevity factor and option keys to localised `en_AU` display labels.
abstract final class TimeL10nHelpers {
  static String factorLabel(AppLocalizations l10n, String factorKey) {
    return switch (factorKey) {
      'exercise' => l10n.timeFactorExercise,
      'companionship' => l10n.timeFactorCompanionship,
      'diet' => l10n.timeFactorDiet,
      'smoking' => l10n.timeFactorSmoking,
      'alcohol' => l10n.timeFactorAlcohol,
      'bmi' => l10n.timeFactorBmi,
      'blood_pressure' => l10n.timeFactorBloodPressure,
      'sleep_stress' => l10n.timeFactorSleepStress,
      'family_longevity' => l10n.timeFactorFamilyLongevity,
      _ => factorKey,
    };
  }

  static String optionLabel(
    AppLocalizations l10n,
    String factorKey,
    String optionKey,
  ) {
    return switch ('$factorKey:$optionKey') {
      'exercise:sedentary' => l10n.timeOptExerciseSedentary,
      'exercise:light' => l10n.timeOptExerciseLight,
      'exercise:moderate' => l10n.timeOptExerciseModerate,
      'exercise:vigorous' => l10n.timeOptExerciseVigorous,
      'companionship:isolated' => l10n.timeOptCompIsolated,
      'companionship:limited' => l10n.timeOptCompLimited,
      'companionship:strong' => l10n.timeOptCompStrong,
      'companionship:thriving' => l10n.timeOptCompThriving,
      'diet:poor' => l10n.timeOptDietPoor,
      'diet:average' => l10n.timeOptDietAverage,
      'diet:balanced' => l10n.timeOptDietBalanced,
      'diet:wholefood' => l10n.timeOptDietWholefood,
      'smoking:current_heavy' => l10n.timeOptSmokeCurrentHeavy,
      'smoking:current_light' => l10n.timeOptSmokeCurrentLight,
      'smoking:former_recent' => l10n.timeOptSmokeFormerRecent,
      'smoking:former_long' => l10n.timeOptSmokeFormerLong,
      'smoking:never' => l10n.timeOptSmokeNever,
      'alcohol:heavy' => l10n.timeOptAlcHeavy,
      'alcohol:above_guidelines' => l10n.timeOptAlcAbove,
      'alcohol:guidelines' => l10n.timeOptAlcGuidelines,
      'alcohol:none' => l10n.timeOptAlcNone,
      'bmi:obese' => l10n.timeOptBmiObese,
      'bmi:overweight' => l10n.timeOptBmiOverweight,
      'bmi:healthy' => l10n.timeOptBmiHealthy,
      'bmi:underweight' => l10n.timeOptBmiUnderweight,
      'blood_pressure:uncontrolled' => l10n.timeOptBpUncontrolled,
      'blood_pressure:managed' => l10n.timeOptBpManaged,
      'blood_pressure:optimal' => l10n.timeOptBpOptimal,
      'sleep_stress:poor' => l10n.timeOptSleepPoor,
      'sleep_stress:variable' => l10n.timeOptSleepVariable,
      'sleep_stress:consistent' => l10n.timeOptSleepConsistent,
      'family_longevity:under_70' => l10n.timeOptFamilyUnder70,
      'family_longevity:average' => l10n.timeOptFamilyAverage,
      'family_longevity:over_85' => l10n.timeOptFamilyOver85,
      _ => optionKey,
    };
  }

  /// Formats a signed year delta (e.g. `+1.5`, `-2.5`, `0.0`).
  static String formatSignedYears(double years) {
    final fixed = years.toStringAsFixed(1);
    if (years > 0) {
      return '+$fixed';
    }
    return fixed;
  }
}
