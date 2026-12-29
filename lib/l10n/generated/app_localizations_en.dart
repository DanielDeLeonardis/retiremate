// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RetireMate';

  @override
  String get appSubtitle => 'Australian Retirement Planning & Management';

  @override
  String get disclaimerBanner =>
      'Informational tool only — RetireMate does not provide licensed financial, tax, legal, or medical advice.';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navTime => 'Time';

  @override
  String get navMoney => 'Money';

  @override
  String get navGlossary => 'Glossary';

  @override
  String get navSettings => 'Settings';

  @override
  String get dashboardTitle => 'Retirement Overview';

  @override
  String get dashboardWelcome =>
      'Plan your time, money, and wellbeing for an Australian retirement.';

  @override
  String get dashboardProfileCardTitle => 'Household Profile';

  @override
  String get dashboardNoProfile =>
      'Set up your household profile in Settings to personalise calculations.';

  @override
  String get dashboardConfigureProfile => 'Configure Profile';

  @override
  String get dashboardHouseholdTypeSingle => 'Single';

  @override
  String get dashboardHouseholdTypeCouple => 'Couple';

  @override
  String dashboardMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
      zero: 'No members added',
    );
    return '$_temp0';
  }

  @override
  String get dashboardPhase1Title => 'Phase 1 Modules (Core)';

  @override
  String get dashboardPhase2Title => 'Phase 2 Modules (Holistic — Upcoming)';

  @override
  String get dashboardRegulatoryCardTitle =>
      'Active Australian Statutory Schedules';

  @override
  String dashboardRegulatorySchedulesCount(int count) {
    return '$count bundled tables ready';
  }

  @override
  String get dashboardOpenModule => 'Open';

  @override
  String get dashboardComingSoon => 'Scheduled in roadmap';

  @override
  String get moduleTimeTitle => 'Time';

  @override
  String get moduleTimeDescription =>
      'ABS/AGA life expectancy percentile tables, couple joint-survivor curves, personalised longevity calculator, and planning horizon.';

  @override
  String dashboardHorizonChip(String age, String years) {
    return 'Planning Horizon: Age $age ($years yrs)';
  }

  @override
  String get timeTabOverview => 'Percentiles & Curve';

  @override
  String get timeTabCalculator => 'Personalised Calculator';

  @override
  String get timeSingleMode => 'Single';

  @override
  String get timeCoupleMode => 'Couple';

  @override
  String get timePrimaryPerson => 'Primary Person';

  @override
  String get timePartnerPerson => 'Partner';

  @override
  String get timeCurrentAgeLabel => 'Current Age';

  @override
  String get timeSexLabel => 'Sex (ABS Table)';

  @override
  String get timeKpiBaselineExpectancy => 'ABS Baseline Expectancy';

  @override
  String get timeKpiPersonalisedExpectancy => 'Personalised Expectancy';

  @override
  String get timeKpiPlanningHorizon => 'Planning Horizon';

  @override
  String timeYearsRemaining(String years, String age) {
    return '$years yrs remaining (to age $age)';
  }

  @override
  String timeAdjustmentDelta(String delta) {
    return '$delta yrs lifestyle adjustment';
  }

  @override
  String timeHorizonSourcePercentile(int percentile) {
    return '${percentile}th percentile target';
  }

  @override
  String get timeHorizonSourceCustom => 'Custom target age';

  @override
  String get timeSelectHorizonTitle => 'Retirement Planning Horizon';

  @override
  String get timeSelectHorizonSubtitle =>
      'Published automatically to Dashboard & Cash Flow Simulator.';

  @override
  String get timeCustomAgeLabel => 'Custom Target Age';

  @override
  String timeCustomAgeInvalid(int minAge) {
    return 'Enter an age between $minAge and 115.';
  }

  @override
  String get timeApplyCustomAge => 'Apply Custom';

  @override
  String get timeClearCustomAge => 'Use Percentile';

  @override
  String get timeSurvivalChartTitle => 'Survival Probability Curve';

  @override
  String get timeSurvivalChartSubtitle =>
      'Based on Australian Life Tables 2020-22 (ABS / AGA)';

  @override
  String get timeChartAgeAxis => 'Age (years)';

  @override
  String get timeChartSurvivalAxis => 'Chance of Surviving (%)';

  @override
  String timeChartTooltipAge(String age) {
    return 'Age $age';
  }

  @override
  String get timeLegendBaseline => 'ABS Baseline';

  @override
  String get timeLegendPersonalised => 'Personalised';

  @override
  String get timeLegendPartner => 'Partner';

  @override
  String get timeLegendJointSurvivor => 'Couple Joint Survivor';

  @override
  String get timePercentilesTableTitle => 'Life Expectancy Percentile Table';

  @override
  String get timeColPercentile => 'Percentile';

  @override
  String get timeColChanceToExceed => 'Chance to Exceed';

  @override
  String get timeColBaselineAge => 'ABS Age (Yrs Left)';

  @override
  String get timeColPersonalisedAge => 'Personalised Age';

  @override
  String get timeColJointYears => 'Joint Horizon';

  @override
  String timePercentileLabel(int percentile) {
    return '${percentile}th';
  }

  @override
  String timeChanceLabel(int pct) {
    return '$pct%';
  }

  @override
  String timeAgeYearsCompact(String age, String years) {
    return 'Age $age (${years}y)';
  }

  @override
  String get timeCalculatorTitle => 'Lifestyle & Longevity Factors';

  @override
  String get timeCalculatorSubtitle =>
      'Adjust factors below to see transparent year-by-year impacts against the Australian baseline.';

  @override
  String get timeCalculatorTargetLabel => 'Editing factors for';

  @override
  String get timeImpactSummaryTitle => 'Factor Impact Breakdown';

  @override
  String timeBreakdownSummary(
    String baselineLabel,
    String baselineYears,
    String personalisedLabel,
    String adjustedYears,
    String deltaYears,
  ) {
    return '$baselineLabel: ${baselineYears}y to $personalisedLabel: ${adjustedYears}y (${deltaYears}y)';
  }

  @override
  String timeYearsShort(String years) {
    return '${years}y';
  }

  @override
  String get timeResetFactors => 'Reset Defaults';

  @override
  String get timeSaveSnapshot => 'Save Snapshot';

  @override
  String timeSnapshotDefaultLabel(String date) {
    return 'Snapshot $date';
  }

  @override
  String get timeSnapshotLabelHint => 'Snapshot label (e.g. Active 2026 Plan)';

  @override
  String get timeSnapshotSaved => 'Longevity snapshot saved.';

  @override
  String timeActiveSnapshotBanner(String label, String date) {
    return 'Using saved snapshot: $label ($date)';
  }

  @override
  String get timeUnsavedChangesBadge => 'Unsaved changes';

  @override
  String get timeRevertSnapshot => 'Revert';

  @override
  String get timeSnapshotActiveBadge => 'Active';

  @override
  String get timeSnapshotLoadButton => 'Use';

  @override
  String get timeSnapshotsHistoryTitle => 'Saved Longevity Snapshots';

  @override
  String get timeNoSnapshots =>
      'No snapshots saved yet. Save a calculation above to track how lifestyle changes shift your outlook over time.';

  @override
  String get timeDeleteSnapshot => 'Delete snapshot';

  @override
  String timeSnapshotSummary(
    int age,
    String baseline,
    String adjusted,
    String delta,
    String horizon,
  ) {
    return 'Age $age • ABS ${baseline}y to Personalised ${adjusted}y (${delta}y) • Horizon Age $horizon';
  }

  @override
  String get timeFactorExercise => 'Exercise & Physical Activity';

  @override
  String get timeFactorCompanionship => 'Companionship & Social Connections';

  @override
  String get timeFactorDiet => 'Diet & Eating Habits';

  @override
  String get timeFactorSmoking => 'Smoking Status';

  @override
  String get timeFactorAlcohol => 'Alcohol Consumption';

  @override
  String get timeFactorBmi => 'Body Weight & BMI';

  @override
  String get timeFactorBloodPressure => 'Blood Pressure & Chronic Conditions';

  @override
  String get timeFactorSleepStress => 'Sleep Quality & Stress';

  @override
  String get timeFactorFamilyLongevity => 'Family Longevity History';

  @override
  String get timeOptExerciseSedentary => 'Sedentary (minimal activity)';

  @override
  String get timeOptExerciseLight => 'Light (occasional walking)';

  @override
  String get timeOptExerciseModerate => 'Moderate (150+ min/wk)';

  @override
  String get timeOptExerciseVigorous => 'Vigorous + Strength training';

  @override
  String get timeOptCompIsolated => 'Socially isolated';

  @override
  String get timeOptCompLimited => 'Limited regular contact';

  @override
  String get timeOptCompStrong => 'Strong partner / friends / family';

  @override
  String get timeOptCompThriving => 'Thriving community & close ties';

  @override
  String get timeOptDietPoor => 'Highly processed / low veg';

  @override
  String get timeOptDietAverage => 'Average Australian diet';

  @override
  String get timeOptDietBalanced => 'Balanced wholefoods';

  @override
  String get timeOptDietWholefood => 'Mediterranean / nutrient-dense';

  @override
  String get timeOptSmokeCurrentHeavy => 'Current heavy smoker';

  @override
  String get timeOptSmokeCurrentLight => 'Current light smoker';

  @override
  String get timeOptSmokeFormerRecent => 'Former smoker (< 10 yrs ago)';

  @override
  String get timeOptSmokeFormerLong => 'Former smoker (10+ yrs ago)';

  @override
  String get timeOptSmokeNever => 'Never smoked';

  @override
  String get timeOptAlcHeavy => 'Heavy (> 20 std drinks/wk)';

  @override
  String get timeOptAlcAbove => 'Above NHMRC guidelines';

  @override
  String get timeOptAlcGuidelines => 'Within NHMRC guidelines (<= 10/wk)';

  @override
  String get timeOptAlcNone => 'None / rare';

  @override
  String get timeOptBmiObese => 'Obese (BMI >= 30)';

  @override
  String get timeOptBmiOverweight => 'Overweight (BMI 25–29.9)';

  @override
  String get timeOptBmiHealthy => 'Healthy range (BMI 18.5–24.9)';

  @override
  String get timeOptBmiUnderweight => 'Underweight (BMI < 18.5)';

  @override
  String get timeOptBpUncontrolled =>
      'Uncontrolled hypertension / chronic illness';

  @override
  String get timeOptBpManaged => 'Well-managed with medication';

  @override
  String get timeOptBpOptimal => 'Optimal blood pressure & markers';

  @override
  String get timeOptSleepPoor => 'Poor sleep / chronic stress';

  @override
  String get timeOptSleepVariable => 'Variable sleep or moderate stress';

  @override
  String get timeOptSleepConsistent => 'Consistent restorative sleep (7–8h)';

  @override
  String get timeOptFamilyUnder70 => 'Parents passed under age 70';

  @override
  String get timeOptFamilyAverage => 'Average family longevity (70–85)';

  @override
  String get timeOptFamilyOver85 => 'Parents lived past age 85';

  @override
  String get timeBmiCalculatorTitle => 'BMI Calculator';

  @override
  String get timeBmiHeightLabel => 'Height (cm)';

  @override
  String get timeBmiWeightLabel => 'Weight (kg)';

  @override
  String get timeBmiApplyButton => 'Apply to BMI';

  @override
  String timeBmiResultLabel(String bmi, String category) {
    return 'BMI $bmi — $category';
  }

  @override
  String timeBmiHealthyRange(String minKg, String maxKg) {
    return 'Healthy weight for this height: $minKg – $maxKg kg';
  }

  @override
  String get timeBmiInvalidInput =>
      'Enter height (100–250 cm) and weight (25–300 kg).';

  @override
  String timeBmiAppliedMessage(String bmi, String category) {
    return 'BMI $bmi applied ($category).';
  }

  @override
  String get moduleMoneyTitle => 'Money';

  @override
  String get moduleMoneyDescription =>
      'Superannuation, Shares, Revenue & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.';

  @override
  String get moduleHealthTitle => 'Health';

  @override
  String get moduleHealthDescription =>
      'Healthspan, risk factors, Australian screening reminders, and private health insurance.';

  @override
  String get moduleHappinessTitle => 'Happiness & Fulfilment';

  @override
  String get moduleHappinessDescription =>
      'Purpose canvas (Gifts + Passions + Values), pursuits, and social connections.';

  @override
  String get moduleTravelTitle => 'Travel';

  @override
  String get moduleTravelDescription =>
      'Bucket list and local holidays, value for money, and solo travel planning.';

  @override
  String get moduleHomeTitle => 'Home';

  @override
  String get moduleHomeDescription =>
      'Planning across lifestyle home, downsizing, retirement communities, and aged care.';

  @override
  String get moduleOtherTitle => 'Tough Decisions';

  @override
  String get moduleOtherDescription =>
      'Checklists and preferences for 10 major retirement and late-life decisions.';

  @override
  String get moneySubSuper => 'Superannuation Tracker';

  @override
  String get moneySubShares => 'Share Tracker';

  @override
  String get moneySubRevExp => 'Revenue & Expense Tracker';

  @override
  String get moneySubBudget => 'Budget Tracker';

  @override
  String get moneySubAssets => 'Assets & Liability Tracker';

  @override
  String get moneySubRetrenchment => 'Retrenchment Calculator';

  @override
  String get moneySubPension => 'Pension Eligibility Calculator';

  @override
  String get moneySubCashFlow => 'Cash Flow Simulator (FIRE)';

  @override
  String get moneySubElectricity => 'Electricity Usage & Expense Tracker';

  @override
  String get moneySignConventionNote =>
      'Canonical sign convention: Income is positive (+), Expenses are negative (-).';

  @override
  String subPhaseScheduled(String subPhase) {
    return 'Scheduled for Sub-Phase $subPhase';
  }

  @override
  String get glossaryTitle => 'Australian Retirement Glossary & Help';

  @override
  String get glossarySearchHint =>
      'Search terms, acronyms, or topics (e.g. TBC, Franking, Deeming)...';

  @override
  String get glossaryAllCategories => 'All Categories';

  @override
  String get glossaryNoResults => 'No glossary entries match your search.';

  @override
  String get glossaryAuthoritativeLinks => 'Authoritative Australian Sources';

  @override
  String glossaryOpenExternalLink(String source) {
    return 'Open on $source';
  }

  @override
  String glossaryLinkLaunchFailed(String url) {
    return 'Could not open external link: $url';
  }

  @override
  String helpTooltip(String term) {
    return 'Explain $term';
  }

  @override
  String get helpDialogClose => 'Close';

  @override
  String get helpTermNotFound =>
      'No help article is registered for this topic yet.';

  @override
  String get settingsTitle => 'Settings & Data Management';

  @override
  String get settingsProfileSection => 'Household Profile';

  @override
  String get settingsProfileNameLabel => 'Household Name';

  @override
  String get settingsHouseholdTypeLabel => 'Household Type';

  @override
  String get settingsStateLabel => 'State / Territory';

  @override
  String get settingsSaveProfile => 'Save Profile';

  @override
  String get settingsProfileSaved => 'Household profile saved.';

  @override
  String get settingsMembersSection => 'Household Members';

  @override
  String get settingsAddMember => 'Add Member';

  @override
  String get settingsEditMember => 'Edit Member';

  @override
  String get settingsMemberNameLabel => 'Member Name';

  @override
  String get settingsMemberDobLabel => 'Date of Birth (dd/MM/yyyy)';

  @override
  String get settingsPickDobTooltip => 'Pick date of birth';

  @override
  String get settingsMemberSexLabel => 'Biological Sex (for ABS Life Tables)';

  @override
  String get settingsSexFemale => 'Female';

  @override
  String get settingsSexMale => 'Male';

  @override
  String get settingsMemberAdded => 'Member added.';

  @override
  String get settingsMemberUpdated => 'Member updated.';

  @override
  String get settingsDeleteMember => 'Remove member';

  @override
  String get settingsNoMembers => 'No household members added yet.';

  @override
  String get settingsThemeSection => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsBackupSection => 'Backup, Restore & Export';

  @override
  String get settingsBackupDescription =>
      'All RetireMate data is stored locally in a 3NF SQLite database. Export a JSON snapshot anytime for safekeeping.';

  @override
  String get settingsExportJson => 'Export JSON Snapshot';

  @override
  String get settingsRestoreJson => 'Validate & Restore JSON';

  @override
  String settingsExportSuccess(int bytes) {
    return 'Exported backup snapshot ($bytes bytes).';
  }

  @override
  String get settingsBackupCancelled => 'Backup export cancelled.';

  @override
  String get settingsRestoreSuccess => 'Backup snapshot restored cleanly.';

  @override
  String get settingsRestoreCancelled => 'Backup restore cancelled.';

  @override
  String settingsRestoreFailed(String error) {
    return 'Backup restore failed: $error';
  }

  @override
  String get settingsRegulatorySection =>
      'Australian Regulatory Rate Schedules';

  @override
  String settingsRegulatoryEffectiveDate(String date) {
    return 'Effective: $date';
  }

  @override
  String settingsRegulatorySource(String source) {
    return 'Source: $source';
  }

  @override
  String get settingsValidationRequired => 'This field is required.';

  @override
  String get settingsValidationInvalidDate =>
      'Enter a valid date in dd/MM/yyyy format.';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String commonError(String message) {
    return 'Something went wrong: $message';
  }

  @override
  String get commonRetry => 'Retry';
}

/// The translations for English, as used in Australia (`en_AU`).
class AppLocalizationsEnAu extends AppLocalizationsEn {
  AppLocalizationsEnAu() : super('en_AU');

  @override
  String get appTitle => 'RetireMate';

  @override
  String get appSubtitle => 'Australian Retirement Planning & Management';

  @override
  String get disclaimerBanner =>
      'Informational tool only — RetireMate does not provide licensed financial, tax, legal, or medical advice.';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navTime => 'Time';

  @override
  String get navMoney => 'Money';

  @override
  String get navGlossary => 'Glossary';

  @override
  String get navSettings => 'Settings';

  @override
  String get dashboardTitle => 'Retirement Overview';

  @override
  String get dashboardWelcome =>
      'Plan your time, money, and wellbeing for an Australian retirement.';

  @override
  String get dashboardProfileCardTitle => 'Household Profile';

  @override
  String get dashboardNoProfile =>
      'Set up your household profile in Settings to personalise calculations.';

  @override
  String get dashboardConfigureProfile => 'Configure Profile';

  @override
  String get dashboardHouseholdTypeSingle => 'Single';

  @override
  String get dashboardHouseholdTypeCouple => 'Couple';

  @override
  String dashboardMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
      zero: 'No members added',
    );
    return '$_temp0';
  }

  @override
  String get dashboardPhase1Title => 'Phase 1 Modules (Core)';

  @override
  String get dashboardPhase2Title => 'Phase 2 Modules (Holistic — Upcoming)';

  @override
  String get dashboardRegulatoryCardTitle =>
      'Active Australian Statutory Schedules';

  @override
  String dashboardRegulatorySchedulesCount(int count) {
    return '$count bundled tables ready';
  }

  @override
  String get dashboardOpenModule => 'Open';

  @override
  String get dashboardComingSoon => 'Scheduled in roadmap';

  @override
  String get moduleTimeTitle => 'Time';

  @override
  String get moduleTimeDescription =>
      'ABS/AGA life expectancy percentile tables, couple joint-survivor curves, personalised longevity calculator, and planning horizon.';

  @override
  String dashboardHorizonChip(String age, String years) {
    return 'Planning Horizon: Age $age ($years yrs)';
  }

  @override
  String get timeTabOverview => 'Percentiles & Curve';

  @override
  String get timeTabCalculator => 'Personalised Calculator';

  @override
  String get timeSingleMode => 'Single';

  @override
  String get timeCoupleMode => 'Couple';

  @override
  String get timePrimaryPerson => 'Primary Person';

  @override
  String get timePartnerPerson => 'Partner';

  @override
  String get timeCurrentAgeLabel => 'Current Age';

  @override
  String get timeSexLabel => 'Sex (ABS Table)';

  @override
  String get timeKpiBaselineExpectancy => 'ABS Baseline Expectancy';

  @override
  String get timeKpiPersonalisedExpectancy => 'Personalised Expectancy';

  @override
  String get timeKpiPlanningHorizon => 'Planning Horizon';

  @override
  String timeYearsRemaining(String years, String age) {
    return '$years yrs remaining (to age $age)';
  }

  @override
  String timeAdjustmentDelta(String delta) {
    return '$delta yrs lifestyle adjustment';
  }

  @override
  String timeHorizonSourcePercentile(int percentile) {
    return '${percentile}th percentile target';
  }

  @override
  String get timeHorizonSourceCustom => 'Custom target age';

  @override
  String get timeSelectHorizonTitle => 'Retirement Planning Horizon';

  @override
  String get timeSelectHorizonSubtitle =>
      'Published automatically to Dashboard & Cash Flow Simulator.';

  @override
  String get timeCustomAgeLabel => 'Custom Target Age';

  @override
  String timeCustomAgeInvalid(int minAge) {
    return 'Enter an age between $minAge and 115.';
  }

  @override
  String get timeApplyCustomAge => 'Apply Custom';

  @override
  String get timeClearCustomAge => 'Use Percentile';

  @override
  String get timeSurvivalChartTitle => 'Survival Probability Curve';

  @override
  String get timeSurvivalChartSubtitle =>
      'Based on Australian Life Tables 2020-22 (ABS / AGA)';

  @override
  String get timeChartAgeAxis => 'Age (years)';

  @override
  String get timeChartSurvivalAxis => 'Chance of Surviving (%)';

  @override
  String timeChartTooltipAge(String age) {
    return 'Age $age';
  }

  @override
  String get timeLegendBaseline => 'ABS Baseline';

  @override
  String get timeLegendPersonalised => 'Personalised';

  @override
  String get timeLegendPartner => 'Partner';

  @override
  String get timeLegendJointSurvivor => 'Couple Joint Survivor';

  @override
  String get timePercentilesTableTitle => 'Life Expectancy Percentile Table';

  @override
  String get timeColPercentile => 'Percentile';

  @override
  String get timeColChanceToExceed => 'Chance to Exceed';

  @override
  String get timeColBaselineAge => 'ABS Age (Yrs Left)';

  @override
  String get timeColPersonalisedAge => 'Personalised Age';

  @override
  String get timeColJointYears => 'Joint Horizon';

  @override
  String timePercentileLabel(int percentile) {
    return '${percentile}th';
  }

  @override
  String timeChanceLabel(int pct) {
    return '$pct%';
  }

  @override
  String timeAgeYearsCompact(String age, String years) {
    return 'Age $age (${years}y)';
  }

  @override
  String get timeCalculatorTitle => 'Lifestyle & Longevity Factors';

  @override
  String get timeCalculatorSubtitle =>
      'Adjust factors below to see transparent year-by-year impacts against the Australian baseline.';

  @override
  String get timeCalculatorTargetLabel => 'Editing factors for';

  @override
  String get timeImpactSummaryTitle => 'Factor Impact Breakdown';

  @override
  String timeBreakdownSummary(
    String baselineLabel,
    String baselineYears,
    String personalisedLabel,
    String adjustedYears,
    String deltaYears,
  ) {
    return '$baselineLabel: ${baselineYears}y to $personalisedLabel: ${adjustedYears}y (${deltaYears}y)';
  }

  @override
  String timeYearsShort(String years) {
    return '${years}y';
  }

  @override
  String get timeResetFactors => 'Reset Defaults';

  @override
  String get timeSaveSnapshot => 'Save Snapshot';

  @override
  String timeSnapshotDefaultLabel(String date) {
    return 'Snapshot $date';
  }

  @override
  String get timeSnapshotLabelHint => 'Snapshot label (e.g. Active 2026 Plan)';

  @override
  String get timeSnapshotSaved => 'Longevity snapshot saved.';

  @override
  String timeActiveSnapshotBanner(String label, String date) {
    return 'Using saved snapshot: $label ($date)';
  }

  @override
  String get timeUnsavedChangesBadge => 'Unsaved changes';

  @override
  String get timeRevertSnapshot => 'Revert';

  @override
  String get timeSnapshotActiveBadge => 'Active';

  @override
  String get timeSnapshotLoadButton => 'Use';

  @override
  String get timeSnapshotsHistoryTitle => 'Saved Longevity Snapshots';

  @override
  String get timeNoSnapshots =>
      'No snapshots saved yet. Save a calculation above to track how lifestyle changes shift your outlook over time.';

  @override
  String get timeDeleteSnapshot => 'Delete snapshot';

  @override
  String timeSnapshotSummary(
    int age,
    String baseline,
    String adjusted,
    String delta,
    String horizon,
  ) {
    return 'Age $age • ABS ${baseline}y to Personalised ${adjusted}y (${delta}y) • Horizon Age $horizon';
  }

  @override
  String get timeFactorExercise => 'Exercise & Physical Activity';

  @override
  String get timeFactorCompanionship => 'Companionship & Social Connections';

  @override
  String get timeFactorDiet => 'Diet & Eating Habits';

  @override
  String get timeFactorSmoking => 'Smoking Status';

  @override
  String get timeFactorAlcohol => 'Alcohol Consumption';

  @override
  String get timeFactorBmi => 'Body Weight & BMI';

  @override
  String get timeFactorBloodPressure => 'Blood Pressure & Chronic Conditions';

  @override
  String get timeFactorSleepStress => 'Sleep Quality & Stress';

  @override
  String get timeFactorFamilyLongevity => 'Family Longevity History';

  @override
  String get timeOptExerciseSedentary => 'Sedentary (minimal activity)';

  @override
  String get timeOptExerciseLight => 'Light (occasional walking)';

  @override
  String get timeOptExerciseModerate => 'Moderate (150+ min/wk)';

  @override
  String get timeOptExerciseVigorous => 'Vigorous + Strength training';

  @override
  String get timeOptCompIsolated => 'Socially isolated';

  @override
  String get timeOptCompLimited => 'Limited regular contact';

  @override
  String get timeOptCompStrong => 'Strong partner / friends / family';

  @override
  String get timeOptCompThriving => 'Thriving community & close ties';

  @override
  String get timeOptDietPoor => 'Highly processed / low veg';

  @override
  String get timeOptDietAverage => 'Average Australian diet';

  @override
  String get timeOptDietBalanced => 'Balanced wholefoods';

  @override
  String get timeOptDietWholefood => 'Mediterranean / nutrient-dense';

  @override
  String get timeOptSmokeCurrentHeavy => 'Current heavy smoker';

  @override
  String get timeOptSmokeCurrentLight => 'Current light smoker';

  @override
  String get timeOptSmokeFormerRecent => 'Former smoker (< 10 yrs ago)';

  @override
  String get timeOptSmokeFormerLong => 'Former smoker (10+ yrs ago)';

  @override
  String get timeOptSmokeNever => 'Never smoked';

  @override
  String get timeOptAlcHeavy => 'Heavy (> 20 std drinks/wk)';

  @override
  String get timeOptAlcAbove => 'Above NHMRC guidelines';

  @override
  String get timeOptAlcGuidelines => 'Within NHMRC guidelines (<= 10/wk)';

  @override
  String get timeOptAlcNone => 'None / rare';

  @override
  String get timeOptBmiObese => 'Obese (BMI >= 30)';

  @override
  String get timeOptBmiOverweight => 'Overweight (BMI 25–29.9)';

  @override
  String get timeOptBmiHealthy => 'Healthy range (BMI 18.5–24.9)';

  @override
  String get timeOptBmiUnderweight => 'Underweight (BMI < 18.5)';

  @override
  String get timeOptBpUncontrolled =>
      'Uncontrolled hypertension / chronic illness';

  @override
  String get timeOptBpManaged => 'Well-managed with medication';

  @override
  String get timeOptBpOptimal => 'Optimal blood pressure & markers';

  @override
  String get timeOptSleepPoor => 'Poor sleep / chronic stress';

  @override
  String get timeOptSleepVariable => 'Variable sleep or moderate stress';

  @override
  String get timeOptSleepConsistent => 'Consistent restorative sleep (7–8h)';

  @override
  String get timeOptFamilyUnder70 => 'Parents passed under age 70';

  @override
  String get timeOptFamilyAverage => 'Average family longevity (70–85)';

  @override
  String get timeOptFamilyOver85 => 'Parents lived past age 85';

  @override
  String get timeBmiCalculatorTitle => 'BMI Calculator';

  @override
  String get timeBmiHeightLabel => 'Height (cm)';

  @override
  String get timeBmiWeightLabel => 'Weight (kg)';

  @override
  String get timeBmiApplyButton => 'Apply to BMI';

  @override
  String timeBmiResultLabel(String bmi, String category) {
    return 'BMI $bmi — $category';
  }

  @override
  String timeBmiHealthyRange(String minKg, String maxKg) {
    return 'Healthy weight for this height: $minKg – $maxKg kg';
  }

  @override
  String get timeBmiInvalidInput =>
      'Enter height (100–250 cm) and weight (25–300 kg).';

  @override
  String timeBmiAppliedMessage(String bmi, String category) {
    return 'BMI $bmi applied ($category).';
  }

  @override
  String get moduleMoneyTitle => 'Money';

  @override
  String get moduleMoneyDescription =>
      'Superannuation, Shares, Revenue & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.';

  @override
  String get moduleHealthTitle => 'Health';

  @override
  String get moduleHealthDescription =>
      'Healthspan, risk factors, Australian screening reminders, and private health insurance.';

  @override
  String get moduleHappinessTitle => 'Happiness & Fulfilment';

  @override
  String get moduleHappinessDescription =>
      'Purpose canvas (Gifts + Passions + Values), pursuits, and social connections.';

  @override
  String get moduleTravelTitle => 'Travel';

  @override
  String get moduleTravelDescription =>
      'Bucket list and local holidays, value for money, and solo travel planning.';

  @override
  String get moduleHomeTitle => 'Home';

  @override
  String get moduleHomeDescription =>
      'Planning across lifestyle home, downsizing, retirement communities, and aged care.';

  @override
  String get moduleOtherTitle => 'Tough Decisions';

  @override
  String get moduleOtherDescription =>
      'Checklists and preferences for 10 major retirement and late-life decisions.';

  @override
  String get moneySubSuper => 'Superannuation Tracker';

  @override
  String get moneySubShares => 'Share Tracker';

  @override
  String get moneySubRevExp => 'Revenue & Expense Tracker';

  @override
  String get moneySubBudget => 'Budget Tracker';

  @override
  String get moneySubAssets => 'Assets & Liability Tracker';

  @override
  String get moneySubRetrenchment => 'Retrenchment Calculator';

  @override
  String get moneySubPension => 'Pension Eligibility Calculator';

  @override
  String get moneySubCashFlow => 'Cash Flow Simulator (FIRE)';

  @override
  String get moneySubElectricity => 'Electricity Usage & Expense Tracker';

  @override
  String get moneySignConventionNote =>
      'Canonical sign convention: Income is positive (+), Expenses are negative (-).';

  @override
  String subPhaseScheduled(String subPhase) {
    return 'Scheduled for Sub-Phase $subPhase';
  }

  @override
  String get glossaryTitle => 'Australian Retirement Glossary & Help';

  @override
  String get glossarySearchHint =>
      'Search terms, acronyms, or topics (e.g. TBC, Franking, Deeming)...';

  @override
  String get glossaryAllCategories => 'All Categories';

  @override
  String get glossaryNoResults => 'No glossary entries match your search.';

  @override
  String get glossaryAuthoritativeLinks => 'Authoritative Australian Sources';

  @override
  String glossaryOpenExternalLink(String source) {
    return 'Open on $source';
  }

  @override
  String glossaryLinkLaunchFailed(String url) {
    return 'Could not open external link: $url';
  }

  @override
  String helpTooltip(String term) {
    return 'Explain $term';
  }

  @override
  String get helpDialogClose => 'Close';

  @override
  String get helpTermNotFound =>
      'No help article is registered for this topic yet.';

  @override
  String get settingsTitle => 'Settings & Data Management';

  @override
  String get settingsProfileSection => 'Household Profile';

  @override
  String get settingsProfileNameLabel => 'Household Name';

  @override
  String get settingsHouseholdTypeLabel => 'Household Type';

  @override
  String get settingsStateLabel => 'State / Territory';

  @override
  String get settingsSaveProfile => 'Save Profile';

  @override
  String get settingsProfileSaved => 'Household profile saved.';

  @override
  String get settingsMembersSection => 'Household Members';

  @override
  String get settingsAddMember => 'Add Member';

  @override
  String get settingsEditMember => 'Edit Member';

  @override
  String get settingsMemberNameLabel => 'Member Name';

  @override
  String get settingsMemberDobLabel => 'Date of Birth (dd/MM/yyyy)';

  @override
  String get settingsPickDobTooltip => 'Pick date of birth';

  @override
  String get settingsMemberSexLabel => 'Biological Sex (for ABS Life Tables)';

  @override
  String get settingsSexFemale => 'Female';

  @override
  String get settingsSexMale => 'Male';

  @override
  String get settingsMemberAdded => 'Member added.';

  @override
  String get settingsMemberUpdated => 'Member updated.';

  @override
  String get settingsDeleteMember => 'Remove member';

  @override
  String get settingsNoMembers => 'No household members added yet.';

  @override
  String get settingsThemeSection => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsBackupSection => 'Backup, Restore & Export';

  @override
  String get settingsBackupDescription =>
      'All RetireMate data is stored locally in a 3NF SQLite database. Export a JSON snapshot anytime for safekeeping.';

  @override
  String get settingsExportJson => 'Export JSON Snapshot';

  @override
  String get settingsRestoreJson => 'Validate & Restore JSON';

  @override
  String settingsExportSuccess(int bytes) {
    return 'Exported backup snapshot ($bytes bytes).';
  }

  @override
  String get settingsBackupCancelled => 'Backup export cancelled.';

  @override
  String get settingsRestoreSuccess => 'Backup snapshot restored cleanly.';

  @override
  String get settingsRestoreCancelled => 'Backup restore cancelled.';

  @override
  String settingsRestoreFailed(String error) {
    return 'Backup restore failed: $error';
  }

  @override
  String get settingsRegulatorySection =>
      'Australian Regulatory Rate Schedules';

  @override
  String settingsRegulatoryEffectiveDate(String date) {
    return 'Effective: $date';
  }

  @override
  String settingsRegulatorySource(String source) {
    return 'Source: $source';
  }

  @override
  String get settingsValidationRequired => 'This field is required.';

  @override
  String get settingsValidationInvalidDate =>
      'Enter a valid date in dd/MM/yyyy format.';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String commonError(String message) {
    return 'Something went wrong: $message';
  }

  @override
  String get commonRetry => 'Retry';
}
