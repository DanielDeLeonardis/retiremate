import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en', 'AU'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'RetireMate'**
  String get appTitle;

  /// No description provided for @disclaimerBanner.
  ///
  /// In en, this message translates to:
  /// **'Informational tool only — RetireMate does not provide licensed financial, tax, legal, or medical advice.'**
  String get disclaimerBanner;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get navTime;

  /// No description provided for @navMoney.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get navMoney;

  /// No description provided for @navGlossary.
  ///
  /// In en, this message translates to:
  /// **'Glossary'**
  String get navGlossary;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Retirement Overview'**
  String get dashboardTitle;

  /// No description provided for @dashboardWelcome.
  ///
  /// In en, this message translates to:
  /// **'Plan your time, money, and wellbeing for an Australian retirement.'**
  String get dashboardWelcome;

  /// No description provided for @dashboardProfileCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Household Profile'**
  String get dashboardProfileCardTitle;

  /// No description provided for @dashboardNoProfile.
  ///
  /// In en, this message translates to:
  /// **'Set up your household profile in Settings to personalise calculations.'**
  String get dashboardNoProfile;

  /// No description provided for @dashboardConfigureProfile.
  ///
  /// In en, this message translates to:
  /// **'Configure Profile'**
  String get dashboardConfigureProfile;

  /// No description provided for @dashboardHouseholdTypeSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get dashboardHouseholdTypeSingle;

  /// No description provided for @dashboardHouseholdTypeCouple.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get dashboardHouseholdTypeCouple;

  /// No description provided for @dashboardMembersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No members added} =1{1 member} other{{count} members}}'**
  String dashboardMembersCount(int count);

  /// No description provided for @dashboardPhase1Title.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 Modules (Core)'**
  String get dashboardPhase1Title;

  /// No description provided for @dashboardPhase2Title.
  ///
  /// In en, this message translates to:
  /// **'Phase 2 Modules (Holistic — Upcoming)'**
  String get dashboardPhase2Title;

  /// No description provided for @dashboardRegulatoryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Australian Statutory Schedules'**
  String get dashboardRegulatoryCardTitle;

  /// No description provided for @dashboardRegulatorySchedulesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} bundled tables ready'**
  String dashboardRegulatorySchedulesCount(int count);

  /// No description provided for @dashboardOpenModule.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get dashboardOpenModule;

  /// No description provided for @dashboardComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Scheduled in roadmap'**
  String get dashboardComingSoon;

  /// No description provided for @moduleTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get moduleTimeTitle;

  /// No description provided for @moduleTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'ABS/AGA life expectancy percentile tables, couple joint-survivor curves, personalised longevity calculator, and planning horizon.'**
  String get moduleTimeDescription;

  /// No description provided for @dashboardHorizonChip.
  ///
  /// In en, this message translates to:
  /// **'Planning Horizon: Age {age} ({years} yrs)'**
  String dashboardHorizonChip(String age, String years);

  /// No description provided for @timeTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Percentiles & Curve'**
  String get timeTabOverview;

  /// No description provided for @timeTabCalculator.
  ///
  /// In en, this message translates to:
  /// **'Personalised Calculator'**
  String get timeTabCalculator;

  /// No description provided for @timeSingleMode.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get timeSingleMode;

  /// No description provided for @timeCoupleMode.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get timeCoupleMode;

  /// No description provided for @timePrimaryPerson.
  ///
  /// In en, this message translates to:
  /// **'Primary Person'**
  String get timePrimaryPerson;

  /// No description provided for @timePartnerPerson.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get timePartnerPerson;

  /// No description provided for @timeCurrentAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Age'**
  String get timeCurrentAgeLabel;

  /// No description provided for @timeSexLabel.
  ///
  /// In en, this message translates to:
  /// **'Sex (ABS Table)'**
  String get timeSexLabel;

  /// No description provided for @timeKpiBaselineExpectancy.
  ///
  /// In en, this message translates to:
  /// **'ABS Baseline Expectancy'**
  String get timeKpiBaselineExpectancy;

  /// No description provided for @timeKpiPersonalisedExpectancy.
  ///
  /// In en, this message translates to:
  /// **'Personalised Expectancy'**
  String get timeKpiPersonalisedExpectancy;

  /// No description provided for @timeKpiPlanningHorizon.
  ///
  /// In en, this message translates to:
  /// **'Planning Horizon'**
  String get timeKpiPlanningHorizon;

  /// No description provided for @timeYearsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{years} yrs remaining (to age {age})'**
  String timeYearsRemaining(String years, String age);

  /// No description provided for @timeAdjustmentDelta.
  ///
  /// In en, this message translates to:
  /// **'{delta} yrs lifestyle adjustment'**
  String timeAdjustmentDelta(String delta);

  /// No description provided for @timeHorizonSourcePercentile.
  ///
  /// In en, this message translates to:
  /// **'{percentile}th percentile target'**
  String timeHorizonSourcePercentile(int percentile);

  /// No description provided for @timeHorizonSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom target age'**
  String get timeHorizonSourceCustom;

  /// No description provided for @timeSelectHorizonTitle.
  ///
  /// In en, this message translates to:
  /// **'Retirement Planning Horizon'**
  String get timeSelectHorizonTitle;

  /// No description provided for @timeSelectHorizonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Published automatically to Dashboard & Cash Flow Simulator.'**
  String get timeSelectHorizonSubtitle;

  /// No description provided for @timeCustomAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom Target Age'**
  String get timeCustomAgeLabel;

  /// No description provided for @timeCustomAgeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an age between {minAge} and 115.'**
  String timeCustomAgeInvalid(int minAge);

  /// No description provided for @timeApplyCustomAge.
  ///
  /// In en, this message translates to:
  /// **'Apply Custom'**
  String get timeApplyCustomAge;

  /// No description provided for @timeClearCustomAge.
  ///
  /// In en, this message translates to:
  /// **'Use Percentile'**
  String get timeClearCustomAge;

  /// No description provided for @timeSurvivalChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Survival Probability Curve'**
  String get timeSurvivalChartTitle;

  /// No description provided for @timeSurvivalChartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Based on Australian Life Tables 2020-22 (ABS / AGA)'**
  String get timeSurvivalChartSubtitle;

  /// No description provided for @timeChartAgeAxis.
  ///
  /// In en, this message translates to:
  /// **'Age (years)'**
  String get timeChartAgeAxis;

  /// No description provided for @timeChartSurvivalAxis.
  ///
  /// In en, this message translates to:
  /// **'Chance of Surviving (%)'**
  String get timeChartSurvivalAxis;

  /// No description provided for @timeChartTooltipAge.
  ///
  /// In en, this message translates to:
  /// **'Age {age}'**
  String timeChartTooltipAge(String age);

  /// No description provided for @timeLegendBaseline.
  ///
  /// In en, this message translates to:
  /// **'ABS Baseline'**
  String get timeLegendBaseline;

  /// No description provided for @timeLegendPersonalised.
  ///
  /// In en, this message translates to:
  /// **'Personalised'**
  String get timeLegendPersonalised;

  /// No description provided for @timeLegendPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get timeLegendPartner;

  /// No description provided for @timeLegendJointSurvivor.
  ///
  /// In en, this message translates to:
  /// **'Couple Joint Survivor'**
  String get timeLegendJointSurvivor;

  /// No description provided for @timePercentilesTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Life Expectancy Percentile Table'**
  String get timePercentilesTableTitle;

  /// No description provided for @timeColPercentile.
  ///
  /// In en, this message translates to:
  /// **'Percentile'**
  String get timeColPercentile;

  /// No description provided for @timeColChanceToExceed.
  ///
  /// In en, this message translates to:
  /// **'Chance to Exceed'**
  String get timeColChanceToExceed;

  /// No description provided for @timeColBaselineAge.
  ///
  /// In en, this message translates to:
  /// **'ABS Age (Yrs Left)'**
  String get timeColBaselineAge;

  /// No description provided for @timeColPersonalisedAge.
  ///
  /// In en, this message translates to:
  /// **'Personalised Age'**
  String get timeColPersonalisedAge;

  /// No description provided for @timeColJointYears.
  ///
  /// In en, this message translates to:
  /// **'Joint Horizon'**
  String get timeColJointYears;

  /// No description provided for @timePercentileLabel.
  ///
  /// In en, this message translates to:
  /// **'{percentile}th'**
  String timePercentileLabel(int percentile);

  /// No description provided for @timeChanceLabel.
  ///
  /// In en, this message translates to:
  /// **'{pct}%'**
  String timeChanceLabel(int pct);

  /// No description provided for @timeAgeYearsCompact.
  ///
  /// In en, this message translates to:
  /// **'Age {age} ({years}y)'**
  String timeAgeYearsCompact(String age, String years);

  /// No description provided for @timeCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle & Longevity Factors'**
  String get timeCalculatorTitle;

  /// No description provided for @timeCalculatorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust factors below to see transparent year-by-year impacts against the Australian baseline.'**
  String get timeCalculatorSubtitle;

  /// No description provided for @timeCalculatorTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Editing factors for'**
  String get timeCalculatorTargetLabel;

  /// No description provided for @timeImpactSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Factor Impact Breakdown'**
  String get timeImpactSummaryTitle;

  /// No description provided for @timeBreakdownSummary.
  ///
  /// In en, this message translates to:
  /// **'{baselineLabel}: {baselineYears}y to {personalisedLabel}: {adjustedYears}y ({deltaYears}y)'**
  String timeBreakdownSummary(
    String baselineLabel,
    String baselineYears,
    String personalisedLabel,
    String adjustedYears,
    String deltaYears,
  );

  /// No description provided for @timeYearsShort.
  ///
  /// In en, this message translates to:
  /// **'{years}y'**
  String timeYearsShort(String years);

  /// No description provided for @timeResetFactors.
  ///
  /// In en, this message translates to:
  /// **'Reset Defaults'**
  String get timeResetFactors;

  /// No description provided for @timeSaveSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Save Snapshot'**
  String get timeSaveSnapshot;

  /// No description provided for @timeSnapshotDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Snapshot {date}'**
  String timeSnapshotDefaultLabel(String date);

  /// No description provided for @timeSnapshotLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Snapshot label (e.g. Active 2026 Plan)'**
  String get timeSnapshotLabelHint;

  /// No description provided for @timeSnapshotSaved.
  ///
  /// In en, this message translates to:
  /// **'Longevity snapshot saved.'**
  String get timeSnapshotSaved;

  /// No description provided for @timeActiveSnapshotBanner.
  ///
  /// In en, this message translates to:
  /// **'Using saved snapshot: {label} ({date})'**
  String timeActiveSnapshotBanner(String label, String date);

  /// No description provided for @timeUnsavedChangesBadge.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get timeUnsavedChangesBadge;

  /// No description provided for @timeRevertSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Revert'**
  String get timeRevertSnapshot;

  /// No description provided for @timeSnapshotActiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get timeSnapshotActiveBadge;

  /// No description provided for @timeSnapshotLoadButton.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get timeSnapshotLoadButton;

  /// No description provided for @timeSnapshotsHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Longevity Snapshots'**
  String get timeSnapshotsHistoryTitle;

  /// No description provided for @timeNoSnapshots.
  ///
  /// In en, this message translates to:
  /// **'No snapshots saved yet. Save a calculation above to track how lifestyle changes shift your outlook over time.'**
  String get timeNoSnapshots;

  /// No description provided for @timeDeleteSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Delete snapshot'**
  String get timeDeleteSnapshot;

  /// No description provided for @timeSnapshotSummary.
  ///
  /// In en, this message translates to:
  /// **'Age {age} • ABS {baseline}y to Personalised {adjusted}y ({delta}y) • Horizon Age {horizon}'**
  String timeSnapshotSummary(
    int age,
    String baseline,
    String adjusted,
    String delta,
    String horizon,
  );

  /// No description provided for @timeFactorExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise & Physical Activity'**
  String get timeFactorExercise;

  /// No description provided for @timeFactorCompanionship.
  ///
  /// In en, this message translates to:
  /// **'Companionship & Social Connections'**
  String get timeFactorCompanionship;

  /// No description provided for @timeFactorDiet.
  ///
  /// In en, this message translates to:
  /// **'Diet & Eating Habits'**
  String get timeFactorDiet;

  /// No description provided for @timeFactorSmoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking Status'**
  String get timeFactorSmoking;

  /// No description provided for @timeFactorAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol Consumption'**
  String get timeFactorAlcohol;

  /// No description provided for @timeFactorBmi.
  ///
  /// In en, this message translates to:
  /// **'Body Weight & BMI'**
  String get timeFactorBmi;

  /// No description provided for @timeFactorBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood Pressure & Chronic Conditions'**
  String get timeFactorBloodPressure;

  /// No description provided for @timeFactorSleepStress.
  ///
  /// In en, this message translates to:
  /// **'Sleep Quality & Stress'**
  String get timeFactorSleepStress;

  /// No description provided for @timeFactorFamilyLongevity.
  ///
  /// In en, this message translates to:
  /// **'Family Longevity History'**
  String get timeFactorFamilyLongevity;

  /// No description provided for @timeOptExerciseSedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary (minimal activity)'**
  String get timeOptExerciseSedentary;

  /// No description provided for @timeOptExerciseLight.
  ///
  /// In en, this message translates to:
  /// **'Light (occasional walking)'**
  String get timeOptExerciseLight;

  /// No description provided for @timeOptExerciseModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate (150+ min/wk)'**
  String get timeOptExerciseModerate;

  /// No description provided for @timeOptExerciseVigorous.
  ///
  /// In en, this message translates to:
  /// **'Vigorous + Strength training'**
  String get timeOptExerciseVigorous;

  /// No description provided for @timeOptCompIsolated.
  ///
  /// In en, this message translates to:
  /// **'Socially isolated'**
  String get timeOptCompIsolated;

  /// No description provided for @timeOptCompLimited.
  ///
  /// In en, this message translates to:
  /// **'Limited regular contact'**
  String get timeOptCompLimited;

  /// No description provided for @timeOptCompStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong partner / friends / family'**
  String get timeOptCompStrong;

  /// No description provided for @timeOptCompThriving.
  ///
  /// In en, this message translates to:
  /// **'Thriving community & close ties'**
  String get timeOptCompThriving;

  /// No description provided for @timeOptDietPoor.
  ///
  /// In en, this message translates to:
  /// **'Highly processed / low veg'**
  String get timeOptDietPoor;

  /// No description provided for @timeOptDietAverage.
  ///
  /// In en, this message translates to:
  /// **'Average Australian diet'**
  String get timeOptDietAverage;

  /// No description provided for @timeOptDietBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced wholefoods'**
  String get timeOptDietBalanced;

  /// No description provided for @timeOptDietWholefood.
  ///
  /// In en, this message translates to:
  /// **'Mediterranean / nutrient-dense'**
  String get timeOptDietWholefood;

  /// No description provided for @timeOptSmokeCurrentHeavy.
  ///
  /// In en, this message translates to:
  /// **'Current heavy smoker'**
  String get timeOptSmokeCurrentHeavy;

  /// No description provided for @timeOptSmokeCurrentLight.
  ///
  /// In en, this message translates to:
  /// **'Current light smoker'**
  String get timeOptSmokeCurrentLight;

  /// No description provided for @timeOptSmokeFormerRecent.
  ///
  /// In en, this message translates to:
  /// **'Former smoker (< 10 yrs ago)'**
  String get timeOptSmokeFormerRecent;

  /// No description provided for @timeOptSmokeFormerLong.
  ///
  /// In en, this message translates to:
  /// **'Former smoker (10+ yrs ago)'**
  String get timeOptSmokeFormerLong;

  /// No description provided for @timeOptSmokeNever.
  ///
  /// In en, this message translates to:
  /// **'Never smoked'**
  String get timeOptSmokeNever;

  /// No description provided for @timeOptAlcHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy (> 20 std drinks/wk)'**
  String get timeOptAlcHeavy;

  /// No description provided for @timeOptAlcAbove.
  ///
  /// In en, this message translates to:
  /// **'Above NHMRC guidelines'**
  String get timeOptAlcAbove;

  /// No description provided for @timeOptAlcGuidelines.
  ///
  /// In en, this message translates to:
  /// **'Within NHMRC guidelines (<= 10/wk)'**
  String get timeOptAlcGuidelines;

  /// No description provided for @timeOptAlcNone.
  ///
  /// In en, this message translates to:
  /// **'None / rare'**
  String get timeOptAlcNone;

  /// No description provided for @timeOptBmiObese.
  ///
  /// In en, this message translates to:
  /// **'Obese (BMI >= 30)'**
  String get timeOptBmiObese;

  /// No description provided for @timeOptBmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight (BMI 25–29.9)'**
  String get timeOptBmiOverweight;

  /// No description provided for @timeOptBmiHealthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy range (BMI 18.5–24.9)'**
  String get timeOptBmiHealthy;

  /// No description provided for @timeOptBmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight (BMI < 18.5)'**
  String get timeOptBmiUnderweight;

  /// No description provided for @timeOptBpUncontrolled.
  ///
  /// In en, this message translates to:
  /// **'Uncontrolled hypertension / chronic illness'**
  String get timeOptBpUncontrolled;

  /// No description provided for @timeOptBpManaged.
  ///
  /// In en, this message translates to:
  /// **'Well-managed with medication'**
  String get timeOptBpManaged;

  /// No description provided for @timeOptBpOptimal.
  ///
  /// In en, this message translates to:
  /// **'Optimal blood pressure & markers'**
  String get timeOptBpOptimal;

  /// No description provided for @timeOptSleepPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor sleep / chronic stress'**
  String get timeOptSleepPoor;

  /// No description provided for @timeOptSleepVariable.
  ///
  /// In en, this message translates to:
  /// **'Variable sleep or moderate stress'**
  String get timeOptSleepVariable;

  /// No description provided for @timeOptSleepConsistent.
  ///
  /// In en, this message translates to:
  /// **'Consistent restorative sleep (7–8h)'**
  String get timeOptSleepConsistent;

  /// No description provided for @timeOptFamilyUnder70.
  ///
  /// In en, this message translates to:
  /// **'Parents passed under age 70'**
  String get timeOptFamilyUnder70;

  /// No description provided for @timeOptFamilyAverage.
  ///
  /// In en, this message translates to:
  /// **'Average family longevity (70–85)'**
  String get timeOptFamilyAverage;

  /// No description provided for @timeOptFamilyOver85.
  ///
  /// In en, this message translates to:
  /// **'Parents lived past age 85'**
  String get timeOptFamilyOver85;

  /// No description provided for @timeBmiCalculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'BMI Calculator'**
  String get timeBmiCalculatorTitle;

  /// No description provided for @timeBmiHeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get timeBmiHeightLabel;

  /// No description provided for @timeBmiWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get timeBmiWeightLabel;

  /// No description provided for @timeBmiApplyButton.
  ///
  /// In en, this message translates to:
  /// **'Apply to BMI'**
  String get timeBmiApplyButton;

  /// No description provided for @timeBmiResultLabel.
  ///
  /// In en, this message translates to:
  /// **'BMI {bmi} — {category}'**
  String timeBmiResultLabel(String bmi, String category);

  /// No description provided for @timeBmiHealthyRange.
  ///
  /// In en, this message translates to:
  /// **'Healthy weight for this height: {minKg} – {maxKg} kg'**
  String timeBmiHealthyRange(String minKg, String maxKg);

  /// No description provided for @timeBmiInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Enter height (100–250 cm) and weight (25–300 kg).'**
  String get timeBmiInvalidInput;

  /// No description provided for @timeBmiAppliedMessage.
  ///
  /// In en, this message translates to:
  /// **'BMI {bmi} applied ({category}).'**
  String timeBmiAppliedMessage(String bmi, String category);

  /// No description provided for @moduleMoneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Money'**
  String get moduleMoneyTitle;

  /// No description provided for @moduleMoneyDescription.
  ///
  /// In en, this message translates to:
  /// **'Superannuation, Shares, Income & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.'**
  String get moduleMoneyDescription;

  /// No description provided for @moduleHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get moduleHealthTitle;

  /// No description provided for @moduleHealthDescription.
  ///
  /// In en, this message translates to:
  /// **'Healthspan, risk factors, Australian screening reminders, and private health insurance.'**
  String get moduleHealthDescription;

  /// No description provided for @moduleHappinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Happiness & Fulfilment'**
  String get moduleHappinessTitle;

  /// No description provided for @moduleHappinessDescription.
  ///
  /// In en, this message translates to:
  /// **'Purpose canvas (Gifts + Passions + Values), pursuits, and social connections.'**
  String get moduleHappinessDescription;

  /// No description provided for @moduleTravelTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get moduleTravelTitle;

  /// No description provided for @moduleTravelDescription.
  ///
  /// In en, this message translates to:
  /// **'Bucket list and local holidays, value for money, and solo travel planning.'**
  String get moduleTravelDescription;

  /// No description provided for @moduleHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get moduleHomeTitle;

  /// No description provided for @moduleHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Planning across lifestyle home, downsizing, retirement communities, and aged care.'**
  String get moduleHomeDescription;

  /// No description provided for @moduleOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'Tough Decisions'**
  String get moduleOtherTitle;

  /// No description provided for @moduleOtherDescription.
  ///
  /// In en, this message translates to:
  /// **'Checklists and preferences for 10 major retirement and late-life decisions.'**
  String get moduleOtherDescription;

  /// No description provided for @moneySubSuper.
  ///
  /// In en, this message translates to:
  /// **'Superannuation Tracker'**
  String get moneySubSuper;

  /// No description provided for @moneySubShares.
  ///
  /// In en, this message translates to:
  /// **'Share Tracker'**
  String get moneySubShares;

  /// No description provided for @moneySubIncExp.
  ///
  /// In en, this message translates to:
  /// **'Income & Expense Tracker'**
  String get moneySubIncExp;

  /// No description provided for @moneySubBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget Tracker'**
  String get moneySubBudget;

  /// No description provided for @moneySubAssets.
  ///
  /// In en, this message translates to:
  /// **'Assets & Liability Tracker'**
  String get moneySubAssets;

  /// No description provided for @moneySubRetrenchment.
  ///
  /// In en, this message translates to:
  /// **'Retrenchment Calculator'**
  String get moneySubRetrenchment;

  /// No description provided for @moneySubPension.
  ///
  /// In en, this message translates to:
  /// **'Pension Eligibility Calculator'**
  String get moneySubPension;

  /// No description provided for @moneySubCashFlow.
  ///
  /// In en, this message translates to:
  /// **'Cash Flow Simulator (FIRE)'**
  String get moneySubCashFlow;

  /// No description provided for @moneySubElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity Usage & Expense Tracker'**
  String get moneySubElectricity;

  /// No description provided for @moneySignConventionNote.
  ///
  /// In en, this message translates to:
  /// **'Canonical sign convention: Income is positive (+), Expenses are negative (-).'**
  String get moneySignConventionNote;

  /// No description provided for @subPhaseScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for Sub-Phase {subPhase}'**
  String subPhaseScheduled(String subPhase);

  /// No description provided for @glossaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Australian Retirement Glossary & Help'**
  String get glossaryTitle;

  /// No description provided for @glossarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search terms, acronyms, or topics (e.g. TBC, Franking, Deeming)...'**
  String get glossarySearchHint;

  /// No description provided for @glossaryAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get glossaryAllCategories;

  /// No description provided for @glossaryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No glossary entries match your search.'**
  String get glossaryNoResults;

  /// No description provided for @glossaryAuthoritativeLinks.
  ///
  /// In en, this message translates to:
  /// **'Authoritative Australian Sources'**
  String get glossaryAuthoritativeLinks;

  /// No description provided for @glossaryOpenExternalLink.
  ///
  /// In en, this message translates to:
  /// **'Open on {source}'**
  String glossaryOpenExternalLink(String source);

  /// No description provided for @glossaryLinkLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open external link: {url}'**
  String glossaryLinkLaunchFailed(String url);

  /// No description provided for @helpTooltip.
  ///
  /// In en, this message translates to:
  /// **'Explain {term}'**
  String helpTooltip(String term);

  /// No description provided for @helpDialogClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get helpDialogClose;

  /// No description provided for @helpTermNotFound.
  ///
  /// In en, this message translates to:
  /// **'No help article is registered for this topic yet.'**
  String get helpTermNotFound;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings & Data Management'**
  String get settingsTitle;

  /// No description provided for @settingsProfileSection.
  ///
  /// In en, this message translates to:
  /// **'Household Profile'**
  String get settingsProfileSection;

  /// No description provided for @settingsProfileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Household Name'**
  String get settingsProfileNameLabel;

  /// No description provided for @settingsHouseholdTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Household Type'**
  String get settingsHouseholdTypeLabel;

  /// No description provided for @settingsStateLabel.
  ///
  /// In en, this message translates to:
  /// **'State / Territory'**
  String get settingsStateLabel;

  /// No description provided for @settingsSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save Profile'**
  String get settingsSaveProfile;

  /// No description provided for @settingsProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Household profile saved.'**
  String get settingsProfileSaved;

  /// No description provided for @settingsMembersSection.
  ///
  /// In en, this message translates to:
  /// **'Household Members'**
  String get settingsMembersSection;

  /// No description provided for @settingsAddMember.
  ///
  /// In en, this message translates to:
  /// **'Add Member'**
  String get settingsAddMember;

  /// No description provided for @settingsEditMember.
  ///
  /// In en, this message translates to:
  /// **'Edit Member'**
  String get settingsEditMember;

  /// No description provided for @settingsMemberNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Member Name'**
  String get settingsMemberNameLabel;

  /// No description provided for @settingsMemberDobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth (dd/MM/yyyy)'**
  String get settingsMemberDobLabel;

  /// No description provided for @settingsPickDobTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pick date of birth'**
  String get settingsPickDobTooltip;

  /// No description provided for @settingsMemberSexLabel.
  ///
  /// In en, this message translates to:
  /// **'Biological Sex (for ABS Life Tables)'**
  String get settingsMemberSexLabel;

  /// No description provided for @settingsSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get settingsSexFemale;

  /// No description provided for @settingsSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get settingsSexMale;

  /// No description provided for @settingsMemberAdded.
  ///
  /// In en, this message translates to:
  /// **'Member added.'**
  String get settingsMemberAdded;

  /// No description provided for @settingsMemberUpdated.
  ///
  /// In en, this message translates to:
  /// **'Member updated.'**
  String get settingsMemberUpdated;

  /// No description provided for @settingsDeleteMember.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get settingsDeleteMember;

  /// No description provided for @settingsNoMembers.
  ///
  /// In en, this message translates to:
  /// **'No household members added yet.'**
  String get settingsNoMembers;

  /// No description provided for @settingsThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsThemeSection;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsBackupSection.
  ///
  /// In en, this message translates to:
  /// **'Backup, Restore & Export'**
  String get settingsBackupSection;

  /// No description provided for @settingsBackupDescription.
  ///
  /// In en, this message translates to:
  /// **'All RetireMate data is stored locally in a 3NF SQLite database. Export a JSON snapshot anytime for safekeeping.'**
  String get settingsBackupDescription;

  /// No description provided for @settingsExportJson.
  ///
  /// In en, this message translates to:
  /// **'Export JSON Snapshot'**
  String get settingsExportJson;

  /// No description provided for @settingsRestoreJson.
  ///
  /// In en, this message translates to:
  /// **'Validate & Restore JSON'**
  String get settingsRestoreJson;

  /// No description provided for @settingsExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Exported backup snapshot ({bytes} bytes).'**
  String settingsExportSuccess(int bytes);

  /// No description provided for @settingsBackupCancelled.
  ///
  /// In en, this message translates to:
  /// **'Backup export cancelled.'**
  String get settingsBackupCancelled;

  /// No description provided for @settingsRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup snapshot restored cleanly.'**
  String get settingsRestoreSuccess;

  /// No description provided for @settingsRestoreCancelled.
  ///
  /// In en, this message translates to:
  /// **'Backup restore cancelled.'**
  String get settingsRestoreCancelled;

  /// No description provided for @settingsRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup restore failed: {error}'**
  String settingsRestoreFailed(String error);

  /// No description provided for @settingsRegulatorySection.
  ///
  /// In en, this message translates to:
  /// **'Australian Regulatory Rate Schedules'**
  String get settingsRegulatorySection;

  /// No description provided for @settingsRegulatoryEffectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Effective: {date}'**
  String settingsRegulatoryEffectiveDate(String date);

  /// No description provided for @settingsRegulatorySource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String settingsRegulatorySource(String source);

  /// No description provided for @settingsValidationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get settingsValidationRequired;

  /// No description provided for @settingsValidationInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid date in dd/MM/yyyy format.'**
  String get settingsValidationInvalidDate;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {message}'**
  String commonError(String message);

  /// No description provided for @incExpTitle.
  ///
  /// In en, this message translates to:
  /// **'Income & Expense Tracker'**
  String get incExpTitle;

  /// No description provided for @incExpTabLedger.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get incExpTabLedger;

  /// No description provided for @incExpTabImport.
  ///
  /// In en, this message translates to:
  /// **'Import & Review'**
  String get incExpTabImport;

  /// No description provided for @incExpTabReports.
  ///
  /// In en, this message translates to:
  /// **'Summaries & Tax'**
  String get incExpTabReports;

  /// No description provided for @incExpTabRules.
  ///
  /// In en, this message translates to:
  /// **'Reference & Rules'**
  String get incExpTabRules;

  /// No description provided for @incExpAddTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get incExpAddTransaction;

  /// No description provided for @incExpEditTransaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get incExpEditTransaction;

  /// No description provided for @incExpDeleteTransaction.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get incExpDeleteTransaction;

  /// No description provided for @incExpBulkMoveButton.
  ///
  /// In en, this message translates to:
  /// **'Move Selected ({count})'**
  String incExpBulkMoveButton(int count);

  /// No description provided for @incExpBulkMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move Selected Transactions to Service'**
  String get incExpBulkMoveTitle;

  /// No description provided for @incExpBulkMoveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Moved {count} transactions to {service}.'**
  String incExpBulkMoveSuccess(int count, String service);

  /// No description provided for @incExpCopyPeriodButton.
  ///
  /// In en, this message translates to:
  /// **'Copy Period'**
  String get incExpCopyPeriodButton;

  /// No description provided for @incExpCopyPeriodTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy Transactions to Another Month'**
  String get incExpCopyPeriodTitle;

  /// No description provided for @incExpCopySourceMonth.
  ///
  /// In en, this message translates to:
  /// **'Source Month (YYYYMM)'**
  String get incExpCopySourceMonth;

  /// No description provided for @incExpCopyTargetYear.
  ///
  /// In en, this message translates to:
  /// **'Target Year'**
  String get incExpCopyTargetYear;

  /// No description provided for @incExpCopyTargetMonth.
  ///
  /// In en, this message translates to:
  /// **'Target Month (1-12)'**
  String get incExpCopyTargetMonth;

  /// No description provided for @incExpCopySuccess.
  ///
  /// In en, this message translates to:
  /// **'Copied {count} transactions.'**
  String incExpCopySuccess(int count);

  /// No description provided for @incExpFilterSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search supplier, service, account, description...'**
  String get incExpFilterSearchHint;

  /// No description provided for @incExpFilterAllMonths.
  ///
  /// In en, this message translates to:
  /// **'All Months'**
  String get incExpFilterAllMonths;

  /// No description provided for @incExpFilterAllServices.
  ///
  /// In en, this message translates to:
  /// **'All Services'**
  String get incExpFilterAllServices;

  /// No description provided for @incExpFilterAllAccounts.
  ///
  /// In en, this message translates to:
  /// **'All Accounts'**
  String get incExpFilterAllAccounts;

  /// No description provided for @incExpFilterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get incExpFilterClear;

  /// No description provided for @incExpTagCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get incExpTagCash;

  /// No description provided for @incExpTagInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get incExpTagInvestment;

  /// No description provided for @incExpTagTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get incExpTagTax;

  /// No description provided for @incExpTagDiscretionary.
  ///
  /// In en, this message translates to:
  /// **'Discretionary'**
  String get incExpTagDiscretionary;

  /// No description provided for @incExpColDatePaid.
  ///
  /// In en, this message translates to:
  /// **'Date Paid'**
  String get incExpColDatePaid;

  /// No description provided for @incExpColDateIssued.
  ///
  /// In en, this message translates to:
  /// **'Date Issued'**
  String get incExpColDateIssued;

  /// No description provided for @incExpColDateApplied.
  ///
  /// In en, this message translates to:
  /// **'Date Applied'**
  String get incExpColDateApplied;

  /// No description provided for @incExpColYearMonth.
  ///
  /// In en, this message translates to:
  /// **'YYYYMM'**
  String get incExpColYearMonth;

  /// No description provided for @incExpColTaxYear.
  ///
  /// In en, this message translates to:
  /// **'Tax Year'**
  String get incExpColTaxYear;

  /// No description provided for @incExpColAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get incExpColAccount;

  /// No description provided for @incExpColSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get incExpColSupplier;

  /// No description provided for @incExpColProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get incExpColProvider;

  /// No description provided for @incExpColService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get incExpColService;

  /// No description provided for @incExpColRefNum.
  ///
  /// In en, this message translates to:
  /// **'Ref #'**
  String get incExpColRefNum;

  /// No description provided for @incExpColDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get incExpColDescription;

  /// No description provided for @incExpColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get incExpColAmount;

  /// No description provided for @incExpColTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get incExpColTags;

  /// No description provided for @incExpColActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get incExpColActions;

  /// No description provided for @incExpNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions match the current filters. Add a transaction or import a NAB CSV statement or Expenses.xlsx workbook.'**
  String get incExpNoTransactions;

  /// No description provided for @incExpKpiIncome.
  ///
  /// In en, this message translates to:
  /// **'Total Income'**
  String get incExpKpiIncome;

  /// No description provided for @incExpKpiExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get incExpKpiExpenses;

  /// No description provided for @incExpKpiNet.
  ///
  /// In en, this message translates to:
  /// **'Net Cash Flow'**
  String get incExpKpiNet;

  /// No description provided for @incExpFieldDatePaid.
  ///
  /// In en, this message translates to:
  /// **'Date Paid (dd/MM/yyyy)'**
  String get incExpFieldDatePaid;

  /// No description provided for @incExpFieldDateIssued.
  ///
  /// In en, this message translates to:
  /// **'Date Issued (optional, dd/MM/yyyy)'**
  String get incExpFieldDateIssued;

  /// No description provided for @incExpFieldAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get incExpFieldAccount;

  /// No description provided for @incExpFieldSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get incExpFieldSupplier;

  /// No description provided for @incExpFieldProvider.
  ///
  /// In en, this message translates to:
  /// **'Provider (optional)'**
  String get incExpFieldProvider;

  /// No description provided for @incExpFieldService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get incExpFieldService;

  /// No description provided for @incExpFieldRefNum.
  ///
  /// In en, this message translates to:
  /// **'Reference Number (optional)'**
  String get incExpFieldRefNum;

  /// No description provided for @incExpFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get incExpFieldDescription;

  /// No description provided for @incExpFieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (Income +, Expense -)'**
  String get incExpFieldAmount;

  /// No description provided for @incExpValidationAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid non-zero amount.'**
  String get incExpValidationAmount;

  /// No description provided for @incExpTransactionSaved.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved.'**
  String get incExpTransactionSaved;

  /// No description provided for @incExpNoneOption.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get incExpNoneOption;

  /// No description provided for @incExpImportStatementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank Statement Processing (NAB CSV)'**
  String get incExpImportStatementsTitle;

  /// No description provided for @incExpImportStatementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import NAB CSV files into a staging review queue, refine rules, re-run idempotently, and commit when verified.'**
  String get incExpImportStatementsSubtitle;

  /// No description provided for @incExpPeriodStart.
  ///
  /// In en, this message translates to:
  /// **'Period Start (dd/MM/yyyy)'**
  String get incExpPeriodStart;

  /// No description provided for @incExpPeriodEnd.
  ///
  /// In en, this message translates to:
  /// **'Period End (dd/MM/yyyy)'**
  String get incExpPeriodEnd;

  /// No description provided for @incExpPickNabCsv.
  ///
  /// In en, this message translates to:
  /// **'Import NAB CSV(s)'**
  String get incExpPickNabCsv;

  /// No description provided for @incExpRerunPeriod.
  ///
  /// In en, this message translates to:
  /// **'Re-Run Rules'**
  String get incExpRerunPeriod;

  /// No description provided for @incExpCommitPeriod.
  ///
  /// In en, this message translates to:
  /// **'Commit Period'**
  String get incExpCommitPeriod;

  /// No description provided for @incExpLegacyImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Historical & Legacy Data Imports'**
  String get incExpLegacyImportTitle;

  /// No description provided for @incExpImportExpensesXlsx.
  ///
  /// In en, this message translates to:
  /// **'Import Expenses.xlsx'**
  String get incExpImportExpensesXlsx;

  /// No description provided for @incExpImportRefDataCsv.
  ///
  /// In en, this message translates to:
  /// **'Import ref_data CSV(s)'**
  String get incExpImportRefDataCsv;

  /// No description provided for @incExpImportCompleted.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported} of {read} rows ({skipped} skipped).'**
  String incExpImportCompleted(int imported, int read, int skipped);

  /// No description provided for @incExpAutoSplitNotice.
  ///
  /// In en, this message translates to:
  /// **'Auto-split services created: {services}'**
  String incExpAutoSplitNotice(String services);

  /// No description provided for @incExpCommitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Committed {count} transactions and finalised period.'**
  String incExpCommitSuccess(int count);

  /// No description provided for @incExpRerunSuccess.
  ///
  /// In en, this message translates to:
  /// **'Re-ran processing rules cleanly on staged batch.'**
  String get incExpRerunSuccess;

  /// No description provided for @incExpReviewFilterAll.
  ///
  /// In en, this message translates to:
  /// **'Staged Final'**
  String get incExpReviewFilterAll;

  /// No description provided for @incExpReviewFilterUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Unmapped'**
  String get incExpReviewFilterUnmapped;

  /// No description provided for @incExpReviewFilterDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped'**
  String get incExpReviewFilterDropped;

  /// No description provided for @incExpStatusUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Unmapped'**
  String get incExpStatusUnmapped;

  /// No description provided for @incExpStatusDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped'**
  String get incExpStatusDropped;

  /// No description provided for @incExpStatusSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get incExpStatusSplit;

  /// No description provided for @incExpStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get incExpStatusReady;

  /// No description provided for @incExpNoStagedPeriod.
  ///
  /// In en, this message translates to:
  /// **'No bank statement period staged yet. Choose a period and import one or more NAB CSV statements above.'**
  String get incExpNoStagedPeriod;

  /// No description provided for @incExpPeriodStatusFinalised.
  ///
  /// In en, this message translates to:
  /// **'Finalised'**
  String get incExpPeriodStatusFinalised;

  /// No description provided for @incExpPeriodStatusInReview.
  ///
  /// In en, this message translates to:
  /// **'In Review'**
  String get incExpPeriodStatusInReview;

  /// No description provided for @incExpReportMonthSummary.
  ///
  /// In en, this message translates to:
  /// **'Month Summary'**
  String get incExpReportMonthSummary;

  /// No description provided for @incExpReportFySummary.
  ///
  /// In en, this message translates to:
  /// **'Financial Year Summary'**
  String get incExpReportFySummary;

  /// No description provided for @incExpReportAccountSummary.
  ///
  /// In en, this message translates to:
  /// **'Account Summary'**
  String get incExpReportAccountSummary;

  /// No description provided for @incExpReportTax.
  ///
  /// In en, this message translates to:
  /// **'Tax Report'**
  String get incExpReportTax;

  /// No description provided for @incExpExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get incExpExportCsv;

  /// No description provided for @incExpExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get incExpExportPdf;

  /// No description provided for @incExpExportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get incExpExportExcel;

  /// No description provided for @incExpExportSaved.
  ///
  /// In en, this message translates to:
  /// **'Exported {fileName}.'**
  String incExpExportSaved(String fileName);

  /// No description provided for @incExpExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Report export cancelled.'**
  String get incExpExportCancelled;

  /// No description provided for @incExpTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get incExpTotalLabel;

  /// No description provided for @incExpTaxYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Australian Financial Year'**
  String get incExpTaxYearLabel;

  /// No description provided for @incExpTaxInvestmentSection.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get incExpTaxInvestmentSection;

  /// No description provided for @incExpTaxNonInvestmentSection.
  ///
  /// In en, this message translates to:
  /// **'Non-Investment'**
  String get incExpTaxNonInvestmentSection;

  /// No description provided for @incExpTaxServiceCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 txn} other{{count} txns}}'**
  String incExpTaxServiceCount(int count);

  /// No description provided for @incExpTaxNoItems.
  ///
  /// In en, this message translates to:
  /// **'No tax-tagged transactions recorded for this section in the selected financial year.'**
  String get incExpTaxNoItems;

  /// No description provided for @incExpNoReportData.
  ///
  /// In en, this message translates to:
  /// **'No transactions match the current report filters.'**
  String get incExpNoReportData;

  /// No description provided for @incExpSectionAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get incExpSectionAccounts;

  /// No description provided for @incExpSectionSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get incExpSectionSuppliers;

  /// No description provided for @incExpSectionProviders.
  ///
  /// In en, this message translates to:
  /// **'Providers'**
  String get incExpSectionProviders;

  /// No description provided for @incExpSectionServices.
  ///
  /// In en, this message translates to:
  /// **'Services (Shared with Budget)'**
  String get incExpSectionServices;

  /// No description provided for @incExpSectionDropRules.
  ///
  /// In en, this message translates to:
  /// **'Drop Transaction Rules'**
  String get incExpSectionDropRules;

  /// No description provided for @incExpSectionMappingRules.
  ///
  /// In en, this message translates to:
  /// **'Transaction Mapping Rules'**
  String get incExpSectionMappingRules;

  /// No description provided for @incExpSectionSplitRules.
  ///
  /// In en, this message translates to:
  /// **'Transaction Split Rules'**
  String get incExpSectionSplitRules;

  /// No description provided for @incExpAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get incExpAddAccount;

  /// No description provided for @incExpAddSupplier.
  ///
  /// In en, this message translates to:
  /// **'Add Supplier'**
  String get incExpAddSupplier;

  /// No description provided for @incExpAddProvider.
  ///
  /// In en, this message translates to:
  /// **'Add Provider'**
  String get incExpAddProvider;

  /// No description provided for @incExpAddService.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get incExpAddService;

  /// No description provided for @incExpAddDropRule.
  ///
  /// In en, this message translates to:
  /// **'Add Drop Rule'**
  String get incExpAddDropRule;

  /// No description provided for @incExpAddMappingRule.
  ///
  /// In en, this message translates to:
  /// **'Add Mapping Rule'**
  String get incExpAddMappingRule;

  /// No description provided for @incExpAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get incExpAccountNumber;

  /// No description provided for @incExpAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get incExpAccountName;

  /// No description provided for @incExpInstitution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get incExpInstitution;

  /// No description provided for @incExpNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get incExpNameLabel;

  /// No description provided for @incExpTransactionTypePattern.
  ///
  /// In en, this message translates to:
  /// **'Transaction Type Pattern'**
  String get incExpTransactionTypePattern;

  /// No description provided for @incExpCategoryPattern.
  ///
  /// In en, this message translates to:
  /// **'Category Pattern (optional)'**
  String get incExpCategoryPattern;

  /// No description provided for @incExpMatchModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Match Mode'**
  String get incExpMatchModeLabel;

  /// No description provided for @incExpDetailsPattern.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details Pattern'**
  String get incExpDetailsPattern;

  /// No description provided for @incExpMerchantPattern.
  ///
  /// In en, this message translates to:
  /// **'Merchant Name Pattern'**
  String get incExpMerchantPattern;

  /// No description provided for @incExpPriorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority (lower runs first)'**
  String get incExpPriorityLabel;

  /// No description provided for @incExpReferenceInUseError.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete while referenced by existing transactions or rules.'**
  String get incExpReferenceInUseError;

  /// No description provided for @incExpQuickCreateRule.
  ///
  /// In en, this message translates to:
  /// **'Create Rule'**
  String get incExpQuickCreateRule;

  /// No description provided for @incExpShowingCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} transactions'**
  String incExpShowingCount(int shown, int total);

  /// No description provided for @incExpDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get incExpDetailsTitle;

  /// No description provided for @incExpViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get incExpViewDetails;

  /// No description provided for @incExpColAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account #'**
  String get incExpColAccountNumber;

  /// No description provided for @incExpSelectMonthsTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter by Months (YYYYMM)'**
  String get incExpSelectMonthsTitle;

  /// No description provided for @incExpMonthsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String incExpMonthsSelectedCount(int count);

  /// No description provided for @incExpSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get incExpSelectAll;

  /// No description provided for @incExpClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get incExpClearSelection;

  /// No description provided for @incExpApplyFilter.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get incExpApplyFilter;

  /// No description provided for @incExpMonthStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Month Start'**
  String get incExpMonthStartLabel;

  /// No description provided for @incExpMonthEndLabel.
  ///
  /// In en, this message translates to:
  /// **'Month End'**
  String get incExpMonthEndLabel;

  /// No description provided for @incExpPresetCurrentFy.
  ///
  /// In en, this message translates to:
  /// **'Current Financial Year'**
  String get incExpPresetCurrentFy;

  /// No description provided for @incExpPresetCurrentCalendar.
  ///
  /// In en, this message translates to:
  /// **'Current Calendar Year'**
  String get incExpPresetCurrentCalendar;

  /// No description provided for @incExpFyFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Financial Years'**
  String get incExpFyFilterLabel;

  /// No description provided for @incExpFySelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} financial years'**
  String incExpFySelectedCount(int count);

  /// No description provided for @incExpFyLatestSix.
  ///
  /// In en, this message translates to:
  /// **'Latest 6'**
  String get incExpFyLatestSix;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @incExpSortButton.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get incExpSortButton;

  /// No description provided for @incExpSortButtonCount.
  ///
  /// In en, this message translates to:
  /// **'Sort ({count})'**
  String incExpSortButtonCount(int count);

  /// No description provided for @incExpSortDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort Transactions'**
  String get incExpSortDialogTitle;

  /// No description provided for @incExpSortAddLevel.
  ///
  /// In en, this message translates to:
  /// **'Add Sort Field'**
  String get incExpSortAddLevel;

  /// No description provided for @incExpSortReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get incExpSortReset;

  /// No description provided for @incExpSortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get incExpSortAscending;

  /// No description provided for @incExpSortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get incExpSortDescending;

  /// No description provided for @incExpSortLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get incExpSortLevelLabel;

  /// No description provided for @incExpSortThenByLabel.
  ///
  /// In en, this message translates to:
  /// **'Then by'**
  String get incExpSortThenByLabel;

  /// No description provided for @incExpSortMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get incExpSortMoveUp;

  /// No description provided for @incExpSortMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get incExpSortMoveDown;

  /// No description provided for @incExpSortRemoveLevel.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get incExpSortRemoveLevel;

  /// No description provided for @incExpEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get incExpEditAccount;

  /// No description provided for @incExpAccountClosedBadge.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get incExpAccountClosedBadge;

  /// No description provided for @incExpAccountClosedLabel.
  ///
  /// In en, this message translates to:
  /// **'Account is closed'**
  String get incExpAccountClosedLabel;

  /// No description provided for @incExpAccountClosedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Exclude from active statement balance checks while retaining historical transactions.'**
  String get incExpAccountClosedSubtitle;

  /// No description provided for @incExpMarkAccountClosed.
  ///
  /// In en, this message translates to:
  /// **'Flag account as closed'**
  String get incExpMarkAccountClosed;

  /// No description provided for @incExpReopenAccount.
  ///
  /// In en, this message translates to:
  /// **'Reopen account'**
  String get incExpReopenAccount;

  /// No description provided for @incExpTransactionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 transactions} =1{1 transaction} other{{count} transactions}}'**
  String incExpTransactionCount(int count);

  /// No description provided for @incExpCannotDeleteWithTransactions.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete while {count, plural, =1{1 transaction is} other{{count} transactions are}} linked.'**
  String incExpCannotDeleteWithTransactions(int count);

  /// No description provided for @incExpMergeButton.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get incExpMergeButton;

  /// No description provided for @incExpMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {entity}'**
  String incExpMergeTitle(String entity);

  /// No description provided for @incExpMergeTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Keep (Merge Into)'**
  String get incExpMergeTargetLabel;

  /// No description provided for @incExpMergeSourcesLabel.
  ///
  /// In en, this message translates to:
  /// **'Select one or more to merge and remove'**
  String get incExpMergeSourcesLabel;

  /// No description provided for @incExpMergeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Filter list...'**
  String get incExpMergeSearchHint;

  /// No description provided for @incExpMergePreview.
  ///
  /// In en, this message translates to:
  /// **'Merge {sources} selected into \"{target}\" ({transactions} transactions will be reassigned).'**
  String incExpMergePreview(int sources, String target, int transactions);

  /// No description provided for @incExpMergeSuccess.
  ///
  /// In en, this message translates to:
  /// **'Merged {sources} into \"{target}\" ({transactions} transactions updated).'**
  String incExpMergeSuccess(int sources, String target, int transactions);

  /// No description provided for @incExpMergeEmptySources.
  ///
  /// In en, this message translates to:
  /// **'No other items available to merge.'**
  String get incExpMergeEmptySources;

  /// No description provided for @incExpAddSplitRule.
  ///
  /// In en, this message translates to:
  /// **'Add Split Rule'**
  String get incExpAddSplitRule;

  /// No description provided for @incExpEditSplitRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Split Rule'**
  String get incExpEditSplitRule;

  /// No description provided for @incExpSplitNeedMappingRule.
  ///
  /// In en, this message translates to:
  /// **'Create at least one Transaction Mapping Rule before adding a split rule.'**
  String get incExpSplitNeedMappingRule;

  /// No description provided for @incExpSplitParentRule.
  ///
  /// In en, this message translates to:
  /// **'Parent Mapping Rule'**
  String get incExpSplitParentRule;

  /// No description provided for @incExpSplitMatchAmount.
  ///
  /// In en, this message translates to:
  /// **'Match Amount (Income +, Expense -)'**
  String get incExpSplitMatchAmount;

  /// No description provided for @incExpSplitTolerance.
  ///
  /// In en, this message translates to:
  /// **'Tolerance (AUD)'**
  String get incExpSplitTolerance;

  /// No description provided for @incExpSplitActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Rule is active'**
  String get incExpSplitActiveLabel;

  /// No description provided for @incExpSplitInactiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get incExpSplitInactiveBadge;

  /// No description provided for @incExpSplitLinesHeading.
  ///
  /// In en, this message translates to:
  /// **'Split Lines'**
  String get incExpSplitLinesHeading;

  /// No description provided for @incExpSplitAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add Split Line'**
  String get incExpSplitAddLine;

  /// No description provided for @incExpSplitLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Line {index}'**
  String incExpSplitLineLabel(int index);

  /// No description provided for @incExpSplitUseRuleDefault.
  ///
  /// In en, this message translates to:
  /// **'Use mapping rule default'**
  String get incExpSplitUseRuleDefault;

  /// No description provided for @incExpSplitLineAmount.
  ///
  /// In en, this message translates to:
  /// **'Split Amount (Income +, Expense -)'**
  String get incExpSplitLineAmount;

  /// No description provided for @incExpSplitLineDescription.
  ///
  /// In en, this message translates to:
  /// **'Description Override (optional)'**
  String get incExpSplitLineDescription;

  /// No description provided for @incExpSplitLineSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier Override (optional)'**
  String get incExpSplitLineSupplier;

  /// No description provided for @incExpSplitLinesSum.
  ///
  /// In en, this message translates to:
  /// **'Lines total: {total}'**
  String incExpSplitLinesSum(String total);

  /// No description provided for @incExpValidationNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number (>= 0).'**
  String get incExpValidationNonNegative;

  /// No description provided for @incExpValidationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get incExpValidationNumber;

  /// No description provided for @incExpEditMappingRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Mapping Rule'**
  String get incExpEditMappingRule;

  /// No description provided for @incExpAccountNumberPattern.
  ///
  /// In en, this message translates to:
  /// **'Account Number Pattern (optional)'**
  String get incExpAccountNumberPattern;

  /// No description provided for @incExpFieldAccountOptional.
  ///
  /// In en, this message translates to:
  /// **'Account (optional)'**
  String get incExpFieldAccountOptional;

  /// No description provided for @incExpStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Step 1 — Select Period & NAB CSV File(s)'**
  String get incExpStep1Title;

  /// No description provided for @incExpStep1Hint.
  ///
  /// In en, this message translates to:
  /// **'You can select one or more NAB CSV statement files at once (for example, bank and credit card accounts). Only transactions within the start and end dates are staged for review — nothing is added to your Transactions ledger until you commit in Step 3.'**
  String get incExpStep1Hint;

  /// No description provided for @incExpStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Step 2 — Review Staged Transactions & Refine Rules'**
  String get incExpStep2Title;

  /// No description provided for @incExpStep2Hint.
  ///
  /// In en, this message translates to:
  /// **'Check unmapped or dropped rows below. Click Create Rule on any unmapped row to map it and automatically re-run rules, or click Re-Run Rules after editing rules in Reference & Rules.'**
  String get incExpStep2Hint;

  /// No description provided for @incExpStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Step 3 — Commit to Transactions Ledger'**
  String get incExpStep3Title;

  /// No description provided for @incExpStep3ReadyHint.
  ///
  /// In en, this message translates to:
  /// **'Ready to commit {count} staged transactions ({dropped} dropped excluded) to your Transactions ledger.'**
  String incExpStep3ReadyHint(int count, int dropped);

  /// No description provided for @incExpStep3UnmappedWarning.
  ///
  /// In en, this message translates to:
  /// **'{unmapped, plural, =1{1 transaction is} other{{unmapped} transactions are}} still unmapped and will be assigned to Unknown if committed now.'**
  String incExpStep3UnmappedWarning(int unmapped);

  /// No description provided for @incExpStep3FinalisedHint.
  ///
  /// In en, this message translates to:
  /// **'This period is finalised — its transactions have already been committed to your Transactions ledger.'**
  String get incExpStep3FinalisedHint;

  /// No description provided for @incExpStagedPeriodsLabel.
  ///
  /// In en, this message translates to:
  /// **'Staged Periods'**
  String get incExpStagedPeriodsLabel;

  /// No description provided for @incExpFilterDescAll.
  ///
  /// In en, this message translates to:
  /// **'Showing all non-dropped transactions that will be added to your Transactions ledger when committed.'**
  String get incExpFilterDescAll;

  /// No description provided for @incExpFilterDescUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Showing transactions with no matching mapping rule. Click Create Rule on a row to map it and re-run.'**
  String get incExpFilterDescUnmapped;

  /// No description provided for @incExpFilterDescDropped.
  ///
  /// In en, this message translates to:
  /// **'Showing internal transfers or notices matched by a Drop Rule — excluded when committing.'**
  String get incExpFilterDescDropped;

  /// No description provided for @incExpNabFilesLoaded.
  ///
  /// In en, this message translates to:
  /// **'Loaded {fileCount, plural, =1{1 CSV file} other{{fileCount} CSV files}} ({fileNames}): {summary}'**
  String incExpNabFilesLoaded(int fileCount, String fileNames, String summary);

  /// No description provided for @incExpLegacyImportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One-off migration tools for existing spreadsheets and rule CSVs. Unlike NAB CSV statements, these import directly without staging.'**
  String get incExpLegacyImportSubtitle;

  /// No description provided for @incExpLegacyExpensesHint.
  ///
  /// In en, this message translates to:
  /// **'Select a single Expenses.xlsx workbook (Transactions worksheet). Legacy signs are converted automatically (Income +, Expenses -), blank references map to Unknown, and rows are imported directly into your Transactions ledger.'**
  String get incExpLegacyExpensesHint;

  /// No description provided for @incExpLegacyRefDataHint.
  ///
  /// In en, this message translates to:
  /// **'Select one or more ref_data CSV files at once (account_mapping.csv, date_processed.csv, drop_transaction_mapping.csv, transaction_mapping.csv, transaction_split_mapping.csv). Files are matched automatically by filename and loaded into Reference & Rules.'**
  String get incExpLegacyRefDataHint;

  /// No description provided for @incExpRefDataRecognised.
  ///
  /// In en, this message translates to:
  /// **'Matched files: {files}'**
  String incExpRefDataRecognised(String files);

  /// No description provided for @incExpRefDataUnrecognised.
  ///
  /// In en, this message translates to:
  /// **'Skipped unrecognised CSV(s): {files}'**
  String incExpRefDataUnrecognised(String files);

  /// No description provided for @incExpNoRowsInFilter.
  ///
  /// In en, this message translates to:
  /// **'No staged transactions match this filter.'**
  String get incExpNoRowsInFilter;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get commonClearSearch;

  /// No description provided for @incExpShowFilters.
  ///
  /// In en, this message translates to:
  /// **'Show filters'**
  String get incExpShowFilters;

  /// No description provided for @incExpHideFilters.
  ///
  /// In en, this message translates to:
  /// **'Hide filters'**
  String get incExpHideFilters;

  /// No description provided for @timeDecreaseAge.
  ///
  /// In en, this message translates to:
  /// **'Decrease age'**
  String get timeDecreaseAge;

  /// No description provided for @timeIncreaseAge.
  ///
  /// In en, this message translates to:
  /// **'Increase age'**
  String get timeIncreaseAge;

  /// No description provided for @commonPickDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get commonPickDateTooltip;

  /// No description provided for @commonConfirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get commonConfirmDeleteTitle;

  /// No description provided for @commonConfirmDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{item}\"? This action cannot be undone.'**
  String commonConfirmDeleteMessage(String item);

  /// No description provided for @commonDuplicateEntryError.
  ///
  /// In en, this message translates to:
  /// **'An entry with this value already exists.'**
  String get commonDuplicateEntryError;

  /// No description provided for @incExpFyLabel.
  ///
  /// In en, this message translates to:
  /// **'30 June {year}'**
  String incExpFyLabel(int year);

  /// No description provided for @incExpEditDropRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Drop Rule'**
  String get incExpEditDropRule;

  /// No description provided for @incExpRulePriorityBadge.
  ///
  /// In en, this message translates to:
  /// **'P{priority}'**
  String incExpRulePriorityBadge(int priority);

  /// No description provided for @incExpRuleAccountPrefix.
  ///
  /// In en, this message translates to:
  /// **'Account: {value}'**
  String incExpRuleAccountPrefix(String value);

  /// No description provided for @incExpRuleAccountNumPrefix.
  ///
  /// In en, this message translates to:
  /// **'Account #: {value}'**
  String incExpRuleAccountNumPrefix(String value);

  /// No description provided for @incExpRuleDetailsPrefix.
  ///
  /// In en, this message translates to:
  /// **'Details: {value}'**
  String incExpRuleDetailsPrefix(String value);

  /// No description provided for @incExpRuleMerchantPrefix.
  ///
  /// In en, this message translates to:
  /// **'Merchant: {value}'**
  String incExpRuleMerchantPrefix(String value);

  /// No description provided for @incExpRuleProviderPrefix.
  ///
  /// In en, this message translates to:
  /// **'Provider: {value}'**
  String incExpRuleProviderPrefix(String value);

  /// No description provided for @incExpSplitRuleFallbackLabel.
  ///
  /// In en, this message translates to:
  /// **'Rule #{id}'**
  String incExpSplitRuleFallbackLabel(int id);

  /// No description provided for @incExpTaxExportSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get incExpTaxExportSection;

  /// No description provided for @incExpTaxExportSubtotal.
  ///
  /// In en, this message translates to:
  /// **'{section} Subtotal'**
  String incExpTaxExportSubtotal(String section);

  /// No description provided for @incExpTaxExportGrandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get incExpTaxExportGrandTotal;

  /// No description provided for @incExpTaxExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Australian Financial Year ending {fyLabel}'**
  String incExpTaxExportSubtitle(String fyLabel);

  /// No description provided for @incExpTaxFilteredTotal.
  ///
  /// In en, this message translates to:
  /// **'Filtered: {filtered} of {total}'**
  String incExpTaxFilteredTotal(String filtered, String total);

  /// No description provided for @incExpDiscardPeriodButton.
  ///
  /// In en, this message translates to:
  /// **'Discard Period'**
  String get incExpDiscardPeriodButton;

  /// No description provided for @incExpDiscardPeriodConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this uncommitted staged period and its raw rows? Committed transactions are not affected.'**
  String get incExpDiscardPeriodConfirm;

  /// No description provided for @incExpDiscardPeriodSuccess.
  ///
  /// In en, this message translates to:
  /// **'Discarded staged period.'**
  String get incExpDiscardPeriodSuccess;

  /// No description provided for @incExpCommitConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Commit Staged Period'**
  String get incExpCommitConfirmTitle;

  /// No description provided for @incExpCommitConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Commit {count} transactions to your Transactions ledger and finalise this period? ({dropped} dropped excluded).'**
  String incExpCommitConfirmMessage(int count, int dropped);

  /// No description provided for @incExpCommitConfirmUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Warning: {unmapped} unmapped transactions will be assigned to Unknown.'**
  String incExpCommitConfirmUnmapped(int unmapped);

  /// No description provided for @incExpEditStagedTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Staged Transaction'**
  String get incExpEditStagedTitle;

  /// No description provided for @incExpEomBalancesHeading.
  ///
  /// In en, this message translates to:
  /// **'End-of-Month Account Balances'**
  String get incExpEomBalancesHeading;

  /// No description provided for @incExpRefSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Filter by name or pattern...'**
  String get incExpRefSearchHint;

  /// No description provided for @incExpRefSortName.
  ///
  /// In en, this message translates to:
  /// **'Name (A–Z)'**
  String get incExpRefSortName;

  /// No description provided for @incExpRefSortMostTxns.
  ///
  /// In en, this message translates to:
  /// **'Most Transactions'**
  String get incExpRefSortMostTxns;

  /// No description provided for @incExpRefSortUnused.
  ///
  /// In en, this message translates to:
  /// **'Unused First'**
  String get incExpRefSortUnused;

  /// No description provided for @incExpShowClosedAccounts.
  ///
  /// In en, this message translates to:
  /// **'Show closed accounts'**
  String get incExpShowClosedAccounts;

  /// No description provided for @dashboardCashFlowCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Current FY Cash Flow'**
  String get dashboardCashFlowCardTitle;

  /// No description provided for @dashboardCashFlowEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transactions recorded for {fyLabel} yet.'**
  String dashboardCashFlowEmpty(String fyLabel);

  /// No description provided for @dashboardCashFlowTxnCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 transactions} =1{1 transaction} other{{count} transactions}} in {fyLabel}'**
  String dashboardCashFlowTxnCount(int count, String fyLabel);

  /// No description provided for @dashboardSchedulesEffective.
  ///
  /// In en, this message translates to:
  /// **'Statutory rates effective through {year}'**
  String dashboardSchedulesEffective(int year);

  /// No description provided for @moneyActiveModulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Available Modules'**
  String get moneyActiveModulesTitle;

  /// No description provided for @moneyUpcomingModulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Modules'**
  String get moneyUpcomingModulesTitle;

  /// No description provided for @moneyIncExpLiveSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions yet} =1{1 transaction} other{{count} transactions}} • Current FY Net: {net}'**
  String moneyIncExpLiveSummary(int count, String net);

  /// No description provided for @timeActuarialScalingNote.
  ///
  /// In en, this message translates to:
  /// **'Actuarial mortality scaling differs slightly from a straight factor sum.'**
  String get timeActuarialScalingNote;

  /// No description provided for @glossaryResultCount.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} topics'**
  String glossaryResultCount(int shown, int total);

  /// No description provided for @settingsLastBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Last backup exported: {date}'**
  String settingsLastBackupLabel(String date);

  /// No description provided for @settingsNoBackupYet.
  ///
  /// In en, this message translates to:
  /// **'No JSON backup exported yet.'**
  String get settingsNoBackupYet;

  /// No description provided for @settingsLocalDataSummary.
  ///
  /// In en, this message translates to:
  /// **'{transactions, plural, =1{1 transaction} other{{transactions} transactions}} • {snapshots, plural, =1{1 longevity snapshot} other{{snapshots} longevity snapshots}} • {bills, plural, =1{1 electricity bill} other{{bills} electricity bills}} • {superAccounts, plural, =1{1 super account} other{{superAccounts} super accounts}} • {superStatements, plural, =1{1 super statement} other{{superStatements} super statements}}'**
  String settingsLocalDataSummary(
    int transactions,
    int snapshots,
    int bills,
    int superAccounts,
    int superStatements,
  );

  /// No description provided for @moneyElecLiveSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No bills recorded yet} =1{1 bill} other{{count} bills}} • Net Cost: {net}'**
  String moneyElecLiveSummary(int count, String net);

  /// No description provided for @elecTabBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get elecTabBills;

  /// No description provided for @elecTabSummary.
  ///
  /// In en, this message translates to:
  /// **'FY Summary'**
  String get elecTabSummary;

  /// No description provided for @elecTabCharts.
  ///
  /// In en, this message translates to:
  /// **'Trends & Charts'**
  String get elecTabCharts;

  /// No description provided for @elecAddBill.
  ///
  /// In en, this message translates to:
  /// **'Add Bill'**
  String get elecAddBill;

  /// No description provided for @elecEditBill.
  ///
  /// In en, this message translates to:
  /// **'Edit Bill'**
  String get elecEditBill;

  /// No description provided for @elecDeleteBill.
  ///
  /// In en, this message translates to:
  /// **'Delete Bill'**
  String get elecDeleteBill;

  /// No description provided for @elecBillSaved.
  ///
  /// In en, this message translates to:
  /// **'Electricity bill saved.'**
  String get elecBillSaved;

  /// No description provided for @elecBillDeleted.
  ///
  /// In en, this message translates to:
  /// **'Electricity bill deleted.'**
  String get elecBillDeleted;

  /// No description provided for @elecImportXlsx.
  ///
  /// In en, this message translates to:
  /// **'Import Expenses.xlsx'**
  String get elecImportXlsx;

  /// No description provided for @elecImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get elecImportCsv;

  /// No description provided for @elecImportResult.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported} of {read} electricity bills ({skipped} skipped).'**
  String elecImportResult(int imported, int read, int skipped);

  /// No description provided for @elecNoBills.
  ///
  /// In en, this message translates to:
  /// **'No electricity bills recorded yet. Add a bill or import the Electricity worksheet from Expenses.xlsx.'**
  String get elecNoBills;

  /// No description provided for @elecNoSummaryData.
  ///
  /// In en, this message translates to:
  /// **'Add or import electricity bills to view the Australian Financial Year summary.'**
  String get elecNoSummaryData;

  /// No description provided for @elecNoChartData.
  ///
  /// In en, this message translates to:
  /// **'Add or import electricity bills to view seasonal daily cost and solar offset trends.'**
  String get elecNoChartData;

  /// No description provided for @elecKpiBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get elecKpiBills;

  /// No description provided for @elecKpiTotalDays.
  ///
  /// In en, this message translates to:
  /// **'Total Days'**
  String get elecKpiTotalDays;

  /// No description provided for @elecKpiTotalCharges.
  ///
  /// In en, this message translates to:
  /// **'Total Charges'**
  String get elecKpiTotalCharges;

  /// No description provided for @elecKpiSolarExport.
  ///
  /// In en, this message translates to:
  /// **'Solar Export'**
  String get elecKpiSolarExport;

  /// No description provided for @elecKpiNetPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid (Net)'**
  String get elecKpiNetPaid;

  /// No description provided for @elecKpiAvgPerDay.
  ///
  /// In en, this message translates to:
  /// **'Avg Cost / Day'**
  String get elecKpiAvgPerDay;

  /// No description provided for @elecFilterAllYears.
  ///
  /// In en, this message translates to:
  /// **'All Financial Years'**
  String get elecFilterAllYears;

  /// No description provided for @elecFieldStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date (dd/MM/yyyy)'**
  String get elecFieldStartDate;

  /// No description provided for @elecFieldEndDate.
  ///
  /// In en, this message translates to:
  /// **'End Date (dd/MM/yyyy)'**
  String get elecFieldEndDate;

  /// No description provided for @elecFieldRetailer.
  ///
  /// In en, this message translates to:
  /// **'Retailer (optional)'**
  String get elecFieldRetailer;

  /// No description provided for @elecFieldPlanName.
  ///
  /// In en, this message translates to:
  /// **'Plan Name (optional)'**
  String get elecFieldPlanName;

  /// No description provided for @elecFieldPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak Charge (\$)'**
  String get elecFieldPeak;

  /// No description provided for @elecFieldOffPeak.
  ///
  /// In en, this message translates to:
  /// **'Off-Peak Charge (\$)'**
  String get elecFieldOffPeak;

  /// No description provided for @elecFieldShoulder.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Charge (\$, optional)'**
  String get elecFieldShoulder;

  /// No description provided for @elecFieldDailySupply.
  ///
  /// In en, this message translates to:
  /// **'Daily Supply Charge (\$)'**
  String get elecFieldDailySupply;

  /// No description provided for @elecFieldSolarExport.
  ///
  /// In en, this message translates to:
  /// **'Solar Export Credit (-\$)'**
  String get elecFieldSolarExport;

  /// No description provided for @elecFieldBillRelief.
  ///
  /// In en, this message translates to:
  /// **'Government Bill Relief (-\$)'**
  String get elecFieldBillRelief;

  /// No description provided for @elecFieldCreditNonBillable.
  ///
  /// In en, this message translates to:
  /// **'Credit Non-Billable Period (-\$)'**
  String get elecFieldCreditNonBillable;

  /// No description provided for @elecFieldReversedCharge.
  ///
  /// In en, this message translates to:
  /// **'Reversed Charge (-\$)'**
  String get elecFieldReversedCharge;

  /// No description provided for @elecFieldPeakKwh.
  ///
  /// In en, this message translates to:
  /// **'Peak Usage (kWh, optional)'**
  String get elecFieldPeakKwh;

  /// No description provided for @elecFieldOffPeakKwh.
  ///
  /// In en, this message translates to:
  /// **'Off-Peak Usage (kWh, optional)'**
  String get elecFieldOffPeakKwh;

  /// No description provided for @elecFieldShoulderKwh.
  ///
  /// In en, this message translates to:
  /// **'Shoulder Usage (kWh, optional)'**
  String get elecFieldShoulderKwh;

  /// No description provided for @elecFieldSolarKwh.
  ///
  /// In en, this message translates to:
  /// **'Solar Export (kWh, optional)'**
  String get elecFieldSolarKwh;

  /// No description provided for @elecFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get elecFieldNotes;

  /// No description provided for @elecSectionDatesMeta.
  ///
  /// In en, this message translates to:
  /// **'Billing Period & Plan'**
  String get elecSectionDatesMeta;

  /// No description provided for @elecSectionCharges.
  ///
  /// In en, this message translates to:
  /// **'Charges (positive \$)'**
  String get elecSectionCharges;

  /// No description provided for @elecSectionCredits.
  ///
  /// In en, this message translates to:
  /// **'Solar & Credits (entered as negative or positive credit)'**
  String get elecSectionCredits;

  /// No description provided for @elecSectionUsageKwh.
  ///
  /// In en, this message translates to:
  /// **'Optional Usage (kWh)'**
  String get elecSectionUsageKwh;

  /// No description provided for @elecValidationEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'End date must be on or after start date.'**
  String get elecValidationEndBeforeStart;

  /// No description provided for @elecValidationInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get elecValidationInvalidNumber;

  /// No description provided for @elecSplitPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Cross-30 June Pro-Rata Split Preview'**
  String get elecSplitPreviewTitle;

  /// No description provided for @elecSplitPreviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This {days}-day bill spans multiple Australian Financial Years and will automatically split into {count} linked segments reconciling to \$0.00 variance.'**
  String elecSplitPreviewSubtitle(int days, int count);

  /// No description provided for @elecSplitSegmentSummary.
  ///
  /// In en, this message translates to:
  /// **'{fyLabel}: {start} – {end} ({days} days) • Charges {charges} • Net {net}'**
  String elecSplitSegmentSummary(
    String fyLabel,
    String start,
    String end,
    int days,
    String charges,
    String net,
  );

  /// No description provided for @elecSplitBadge.
  ///
  /// In en, this message translates to:
  /// **'Split across {count} FYs'**
  String elecSplitBadge(int count);

  /// No description provided for @elecLiveTotalsSummary.
  ///
  /// In en, this message translates to:
  /// **'{days} days • Charges {charges} • After Solar {afterSolar} • Net {net} ({perDay}/day)'**
  String elecLiveTotalsSummary(
    int days,
    String charges,
    String afterSolar,
    String net,
    String perDay,
  );

  /// No description provided for @elecColStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get elecColStartDate;

  /// No description provided for @elecColEndDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get elecColEndDate;

  /// No description provided for @elecColPlan.
  ///
  /// In en, this message translates to:
  /// **'Retailer / Plan'**
  String get elecColPlan;

  /// No description provided for @elecColUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage (kWh)'**
  String get elecColUsage;

  /// No description provided for @elecColTaxYear.
  ///
  /// In en, this message translates to:
  /// **'Tax Year'**
  String get elecColTaxYear;

  /// No description provided for @elecColDays.
  ///
  /// In en, this message translates to:
  /// **'Total Days'**
  String get elecColDays;

  /// No description provided for @elecColPeak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get elecColPeak;

  /// No description provided for @elecColOffPeak.
  ///
  /// In en, this message translates to:
  /// **'Off-Peak'**
  String get elecColOffPeak;

  /// No description provided for @elecColShoulder.
  ///
  /// In en, this message translates to:
  /// **'Shoulder'**
  String get elecColShoulder;

  /// No description provided for @elecColDailySupply.
  ///
  /// In en, this message translates to:
  /// **'Daily Supply'**
  String get elecColDailySupply;

  /// No description provided for @elecColTotalCharges.
  ///
  /// In en, this message translates to:
  /// **'Total Charges'**
  String get elecColTotalCharges;

  /// No description provided for @elecColSolarExport.
  ///
  /// In en, this message translates to:
  /// **'Solar Export'**
  String get elecColSolarExport;

  /// No description provided for @elecColAfterSolar.
  ///
  /// In en, this message translates to:
  /// **'After Solar'**
  String get elecColAfterSolar;

  /// No description provided for @elecColBillRelief.
  ///
  /// In en, this message translates to:
  /// **'Bill Relief'**
  String get elecColBillRelief;

  /// No description provided for @elecColCreditNonBillable.
  ///
  /// In en, this message translates to:
  /// **'Non-Billable Credit'**
  String get elecColCreditNonBillable;

  /// No description provided for @elecColReversedCharge.
  ///
  /// In en, this message translates to:
  /// **'Reversed Charge'**
  String get elecColReversedCharge;

  /// No description provided for @elecColTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get elecColTotalPaid;

  /// No description provided for @elecColAvgCostPerDay.
  ///
  /// In en, this message translates to:
  /// **'Avg Cost/Day'**
  String get elecColAvgCostPerDay;

  /// No description provided for @elecColAvgChargePerDay.
  ///
  /// In en, this message translates to:
  /// **'Avg Charge/Day'**
  String get elecColAvgChargePerDay;

  /// No description provided for @elecColAvgAfterSolarPerDay.
  ///
  /// In en, this message translates to:
  /// **'Avg After Solar/Day'**
  String get elecColAvgAfterSolarPerDay;

  /// No description provided for @elecColAvgSolarPerDay.
  ///
  /// In en, this message translates to:
  /// **'Avg Solar/Day'**
  String get elecColAvgSolarPerDay;

  /// No description provided for @elecSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Electricity Summary by Australian Financial Year'**
  String get elecSummaryTitle;

  /// No description provided for @elecSummaryTotalResult.
  ///
  /// In en, this message translates to:
  /// **'Total Result'**
  String get elecSummaryTotalResult;

  /// No description provided for @elecExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grouped by Australian Financial Year (1 July – 30 June)'**
  String get elecExportSubtitle;

  /// No description provided for @elecChartDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Daily Charges, Solar Offset & Net Cost (\$/day)'**
  String get elecChartDailyTitle;

  /// No description provided for @elecChartDailySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compare daily grid charges, solar export credits, and net daily cost across billing periods.'**
  String get elecChartDailySubtitle;

  /// No description provided for @elecChartFyTitle.
  ///
  /// In en, this message translates to:
  /// **'Annual Electricity Cost Breakdown by Financial Year (\$)'**
  String get elecChartFyTitle;

  /// No description provided for @elecChartFySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Total grid charges vs solar export offset and net amount paid per Australian Financial Year.'**
  String get elecChartFySubtitle;

  /// No description provided for @elecLegendChargesDay.
  ///
  /// In en, this message translates to:
  /// **'Charges / day'**
  String get elecLegendChargesDay;

  /// No description provided for @elecLegendAfterSolarDay.
  ///
  /// In en, this message translates to:
  /// **'After Solar / day'**
  String get elecLegendAfterSolarDay;

  /// No description provided for @elecLegendNetDay.
  ///
  /// In en, this message translates to:
  /// **'Net Cost / day'**
  String get elecLegendNetDay;

  /// No description provided for @elecLegendSolarDay.
  ///
  /// In en, this message translates to:
  /// **'Solar Export / day'**
  String get elecLegendSolarDay;

  /// No description provided for @elecLegendTotalCharges.
  ///
  /// In en, this message translates to:
  /// **'Total Charges'**
  String get elecLegendTotalCharges;

  /// No description provided for @elecLegendSolarOffset.
  ///
  /// In en, this message translates to:
  /// **'Solar Offset'**
  String get elecLegendSolarOffset;

  /// No description provided for @elecLegendNetPaid.
  ///
  /// In en, this message translates to:
  /// **'Net Paid'**
  String get elecLegendNetPaid;

  /// No description provided for @elecUsageBadge.
  ///
  /// In en, this message translates to:
  /// **'{usage} kWh used • {solar} kWh exported'**
  String elecUsageBadge(String usage, String solar);

  /// No description provided for @dashboardRatesStaleHint.
  ///
  /// In en, this message translates to:
  /// **'Bundled rates may need updating for {year}.'**
  String dashboardRatesStaleHint(int year);

  /// No description provided for @timeBmiApplied.
  ///
  /// In en, this message translates to:
  /// **'BMI Applied'**
  String get timeBmiApplied;

  /// No description provided for @incExpRefSectionServicesChip.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get incExpRefSectionServicesChip;

  /// No description provided for @incExpFilterSearchHintShort.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get incExpFilterSearchHintShort;

  /// No description provided for @elecValidationNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 or a positive number.'**
  String get elecValidationNonNegative;

  /// No description provided for @elecCreditsHelper.
  ///
  /// In en, this message translates to:
  /// **'Credits may be entered as positive or negative values; RetireMate stores them as negative offsets.'**
  String get elecCreditsHelper;

  /// No description provided for @elecOverlapWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Overlapping billing period detected'**
  String get elecOverlapWarningTitle;

  /// No description provided for @elecOverlapWarningBody.
  ///
  /// In en, this message translates to:
  /// **'Overlaps existing bill {start} – {end}. Saving will include both periods in FY totals.'**
  String elecOverlapWarningBody(String start, String end);

  /// No description provided for @elecFyShortLabel.
  ///
  /// In en, this message translates to:
  /// **'FY {year}'**
  String elecFyShortLabel(int year);

  /// No description provided for @elecChartTooltipPerDay.
  ///
  /// In en, this message translates to:
  /// **'{series}: {amount}/day'**
  String elecChartTooltipPerDay(String series, String amount);

  /// No description provided for @elecSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search retailer, plan, or notes...'**
  String get elecSearchHint;

  /// No description provided for @elecSortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get elecSortLabel;

  /// No description provided for @elecSortDateDesc.
  ///
  /// In en, this message translates to:
  /// **'Date (Newest first)'**
  String get elecSortDateDesc;

  /// No description provided for @elecSortDateAsc.
  ///
  /// In en, this message translates to:
  /// **'Date (Oldest first)'**
  String get elecSortDateAsc;

  /// No description provided for @elecSortPaidDesc.
  ///
  /// In en, this message translates to:
  /// **'Total Paid (Highest)'**
  String get elecSortPaidDesc;

  /// No description provided for @elecSortPaidAsc.
  ///
  /// In en, this message translates to:
  /// **'Total Paid (Lowest)'**
  String get elecSortPaidAsc;

  /// No description provided for @elecSortAvgDayDesc.
  ///
  /// In en, this message translates to:
  /// **'Avg Cost / Day (Highest)'**
  String get elecSortAvgDayDesc;

  /// No description provided for @elecSortChargesDesc.
  ///
  /// In en, this message translates to:
  /// **'Total Charges (Highest)'**
  String get elecSortChargesDesc;

  /// No description provided for @elecNotesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bill notes: {notes}'**
  String elecNotesTooltip(String notes);

  /// No description provided for @moneySuperLiveSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No accounts recorded yet} =1{1 account} other{{count} accounts}} • Balance: {balance}'**
  String moneySuperLiveSummary(int count, String balance);

  /// No description provided for @superTabAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts & Nominations'**
  String get superTabAccounts;

  /// No description provided for @superTabStatements.
  ///
  /// In en, this message translates to:
  /// **'Statements'**
  String get superTabStatements;

  /// No description provided for @superTabCharts.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Charts'**
  String get superTabCharts;

  /// No description provided for @superAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Super Account'**
  String get superAddAccount;

  /// No description provided for @superEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Super Account'**
  String get superEditAccount;

  /// No description provided for @superDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Super Account'**
  String get superDeleteAccount;

  /// No description provided for @superAccountSaved.
  ///
  /// In en, this message translates to:
  /// **'Superannuation account saved.'**
  String get superAccountSaved;

  /// No description provided for @superAccountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Superannuation account deleted.'**
  String get superAccountDeleted;

  /// No description provided for @superNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No superannuation accounts recorded yet. Add an account to track balances, investment categories, binding death nominations, and historical statements.'**
  String get superNoAccounts;

  /// No description provided for @superKpiTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Super Balance'**
  String get superKpiTotalBalance;

  /// No description provided for @superKpiActiveAccounts.
  ///
  /// In en, this message translates to:
  /// **'Active Accounts'**
  String get superKpiActiveAccounts;

  /// No description provided for @superKpiStatements.
  ///
  /// In en, this message translates to:
  /// **'Statements'**
  String get superKpiStatements;

  /// No description provided for @superKpiNominationAlerts.
  ///
  /// In en, this message translates to:
  /// **'Nomination Alerts'**
  String get superKpiNominationAlerts;

  /// No description provided for @superPhaseAccumulation.
  ///
  /// In en, this message translates to:
  /// **'Accumulation'**
  String get superPhaseAccumulation;

  /// No description provided for @superPhaseTtr.
  ///
  /// In en, this message translates to:
  /// **'Transition to Retirement (TTR)'**
  String get superPhaseTtr;

  /// No description provided for @superPhasePension.
  ///
  /// In en, this message translates to:
  /// **'Account-Based Pension'**
  String get superPhasePension;

  /// No description provided for @superFieldFundName.
  ///
  /// In en, this message translates to:
  /// **'Super Fund Name'**
  String get superFieldFundName;

  /// No description provided for @superFieldAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get superFieldAccountName;

  /// No description provided for @superFieldAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Member / Account Number (optional)'**
  String get superFieldAccountNumber;

  /// No description provided for @superFieldMember.
  ///
  /// In en, this message translates to:
  /// **'Household Member (optional)'**
  String get superFieldMember;

  /// No description provided for @superFieldMemberUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get superFieldMemberUnassigned;

  /// No description provided for @superFieldPhase.
  ///
  /// In en, this message translates to:
  /// **'Account Phase'**
  String get superFieldPhase;

  /// No description provided for @superFieldTaxFree.
  ///
  /// In en, this message translates to:
  /// **'Tax-Free Component (\$, optional)'**
  String get superFieldTaxFree;

  /// No description provided for @superFieldTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable Component (\$, optional)'**
  String get superFieldTaxable;

  /// No description provided for @superFieldActive.
  ///
  /// In en, this message translates to:
  /// **'Active Account'**
  String get superFieldActive;

  /// No description provided for @superFieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get superFieldNotes;

  /// No description provided for @superStrategyTitle.
  ///
  /// In en, this message translates to:
  /// **'Investment Category'**
  String get superStrategyTitle;

  /// No description provided for @superStrategyManage.
  ///
  /// In en, this message translates to:
  /// **'Update Strategy'**
  String get superStrategyManage;

  /// No description provided for @superStrategyHistory.
  ///
  /// In en, this message translates to:
  /// **'Strategy History'**
  String get superStrategyHistory;

  /// No description provided for @superStrategyNone.
  ///
  /// In en, this message translates to:
  /// **'No investment category recorded yet.'**
  String get superStrategyNone;

  /// No description provided for @superStrategyEffectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Effective Date (dd/MM/yyyy)'**
  String get superStrategyEffectiveDate;

  /// No description provided for @superStrategyAddRow.
  ///
  /// In en, this message translates to:
  /// **'Add Option'**
  String get superStrategyAddRow;

  /// No description provided for @superStrategyCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Investment Option'**
  String get superStrategyCategoryLabel;

  /// No description provided for @superStrategyPctLabel.
  ///
  /// In en, this message translates to:
  /// **'Allocation (%)'**
  String get superStrategyPctLabel;

  /// No description provided for @superStrategyTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Allocation: {pct}%'**
  String superStrategyTotalLabel(String pct);

  /// No description provided for @superStrategyValidationTotal.
  ///
  /// In en, this message translates to:
  /// **'Investment allocations must sum to exactly 100%.'**
  String get superStrategyValidationTotal;

  /// No description provided for @superStrategySaved.
  ///
  /// In en, this message translates to:
  /// **'Investment strategy saved.'**
  String get superStrategySaved;

  /// No description provided for @superStrategyEffectiveCaption.
  ///
  /// In en, this message translates to:
  /// **'Effective {date}'**
  String superStrategyEffectiveCaption(String date);

  /// No description provided for @superNomTitle.
  ///
  /// In en, this message translates to:
  /// **'Death Benefit Nomination'**
  String get superNomTitle;

  /// No description provided for @superNomManage.
  ///
  /// In en, this message translates to:
  /// **'Manage Nomination'**
  String get superNomManage;

  /// No description provided for @superNomTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Nomination Type'**
  String get superNomTypeLabel;

  /// No description provided for @superNomTypeBindingLapsing.
  ///
  /// In en, this message translates to:
  /// **'Binding (Lapsing — 3 Years)'**
  String get superNomTypeBindingLapsing;

  /// No description provided for @superNomTypeBindingNonLapsing.
  ///
  /// In en, this message translates to:
  /// **'Binding (Non-Lapsing)'**
  String get superNomTypeBindingNonLapsing;

  /// No description provided for @superNomTypeNonBinding.
  ///
  /// In en, this message translates to:
  /// **'Non-Binding'**
  String get superNomTypeNonBinding;

  /// No description provided for @superNomTypeReversionary.
  ///
  /// In en, this message translates to:
  /// **'Reversionary Pension'**
  String get superNomTypeReversionary;

  /// No description provided for @superNomTypeNone.
  ///
  /// In en, this message translates to:
  /// **'No Nomination'**
  String get superNomTypeNone;

  /// No description provided for @superNomEffectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Signed / Effective Date (dd/MM/yyyy)'**
  String get superNomEffectiveDate;

  /// No description provided for @superNomExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date (dd/MM/yyyy)'**
  String get superNomExpiryDate;

  /// No description provided for @superNomBeneficiariesTitle.
  ///
  /// In en, this message translates to:
  /// **'Nominated Beneficiaries'**
  String get superNomBeneficiariesTitle;

  /// No description provided for @superNomAddBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Add Beneficiary'**
  String get superNomAddBeneficiary;

  /// No description provided for @superNomBeneficiaryName.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary Name'**
  String get superNomBeneficiaryName;

  /// No description provided for @superNomRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get superNomRelationship;

  /// No description provided for @superNomRelSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse / Partner'**
  String get superNomRelSpouse;

  /// No description provided for @superNomRelChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get superNomRelChild;

  /// No description provided for @superNomRelFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial Dependant'**
  String get superNomRelFinancial;

  /// No description provided for @superNomRelInterdependency.
  ///
  /// In en, this message translates to:
  /// **'Interdependency'**
  String get superNomRelInterdependency;

  /// No description provided for @superNomRelLpr.
  ///
  /// In en, this message translates to:
  /// **'Legal Personal Representative (Estate)'**
  String get superNomRelLpr;

  /// No description provided for @superNomTaxDependant.
  ///
  /// In en, this message translates to:
  /// **'Tax Dependant'**
  String get superNomTaxDependant;

  /// No description provided for @superNomNonTaxDependant.
  ///
  /// In en, this message translates to:
  /// **'Non-Tax Dependant'**
  String get superNomNonTaxDependant;

  /// No description provided for @superNomValidationTotal.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary allocations must sum to exactly 100%.'**
  String get superNomValidationTotal;

  /// No description provided for @superNomSaved.
  ///
  /// In en, this message translates to:
  /// **'Death benefit nomination saved.'**
  String get superNomSaved;

  /// No description provided for @superNomStatusMissing.
  ///
  /// In en, this message translates to:
  /// **'No valid nomination recorded'**
  String get superNomStatusMissing;

  /// No description provided for @superNomStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired {days} days ago — renew immediately'**
  String superNomStatusExpired(int days);

  /// No description provided for @superNomStatusExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days} days ({date})'**
  String superNomStatusExpiringSoon(int days, String date);

  /// No description provided for @superNomStatusValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String superNomStatusValidUntil(String date);

  /// No description provided for @superNomStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active nomination'**
  String get superNomStatusActive;

  /// No description provided for @superLatestBalanceCaption.
  ///
  /// In en, this message translates to:
  /// **'Latest balance ({date})'**
  String superLatestBalanceCaption(String date);

  /// No description provided for @superNoStatementsYet.
  ///
  /// In en, this message translates to:
  /// **'No statements recorded for this account yet. Add a statement or import Superannuation Statement Summary.xlsx.'**
  String get superNoStatementsYet;

  /// No description provided for @superAddStatement.
  ///
  /// In en, this message translates to:
  /// **'Add Statement'**
  String get superAddStatement;

  /// No description provided for @superEditStatement.
  ///
  /// In en, this message translates to:
  /// **'Edit Statement'**
  String get superEditStatement;

  /// No description provided for @superDeleteStatement.
  ///
  /// In en, this message translates to:
  /// **'Delete Statement'**
  String get superDeleteStatement;

  /// No description provided for @superStatementSaved.
  ///
  /// In en, this message translates to:
  /// **'Superannuation statement saved.'**
  String get superStatementSaved;

  /// No description provided for @superStatementDeleted.
  ///
  /// In en, this message translates to:
  /// **'Superannuation statement deleted.'**
  String get superStatementDeleted;

  /// No description provided for @superImportXlsx.
  ///
  /// In en, this message translates to:
  /// **'Import Summary.xlsx'**
  String get superImportXlsx;

  /// No description provided for @superImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get superImportCsv;

  /// No description provided for @superImportResult.
  ///
  /// In en, this message translates to:
  /// **'Imported {imported} of {read} superannuation statements ({skipped} skipped).'**
  String superImportResult(int imported, int read, int skipped);

  /// No description provided for @superSelectAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Super Account'**
  String get superSelectAccountLabel;

  /// No description provided for @superRollingWindowLabel.
  ///
  /// In en, this message translates to:
  /// **'Rolling Avg'**
  String get superRollingWindowLabel;

  /// No description provided for @superRollingYearsOption.
  ///
  /// In en, this message translates to:
  /// **'{years}-Period Avg'**
  String superRollingYearsOption(int years);

  /// No description provided for @superStatementDateField.
  ///
  /// In en, this message translates to:
  /// **'Statement Date (dd/MM/yyyy)'**
  String get superStatementDateField;

  /// No description provided for @superSectionCoreBalances.
  ///
  /// In en, this message translates to:
  /// **'Balances, Contributions & Costs'**
  String get superSectionCoreBalances;

  /// No description provided for @superSectionContributions.
  ///
  /// In en, this message translates to:
  /// **'Optional Contribution Breakdown (\$)'**
  String get superSectionContributions;

  /// No description provided for @superSectionInsurance.
  ///
  /// In en, this message translates to:
  /// **'Death, TPD & Income Protection Benefits (\$)'**
  String get superSectionInsurance;

  /// No description provided for @superOutflowHelper.
  ///
  /// In en, this message translates to:
  /// **'Payments Out, Insurance Premiums, and Fixed Costs are stored as negative outflows; Net Tax and Investment Earnings accept positive or negative values.'**
  String get superOutflowHelper;

  /// No description provided for @superFieldSalary.
  ///
  /// In en, this message translates to:
  /// **'Reported Salary (\$)'**
  String get superFieldSalary;

  /// No description provided for @superFieldOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening Balance (\$)'**
  String get superFieldOpening;

  /// No description provided for @superFieldPaymentsIn.
  ///
  /// In en, this message translates to:
  /// **'Total Payments In (\$)'**
  String get superFieldPaymentsIn;

  /// No description provided for @superFieldEmployerSg.
  ///
  /// In en, this message translates to:
  /// **'Employer SG (\$)'**
  String get superFieldEmployerSg;

  /// No description provided for @superFieldSalSac.
  ///
  /// In en, this message translates to:
  /// **'Salary Sacrifice (\$)'**
  String get superFieldSalSac;

  /// No description provided for @superFieldPersConc.
  ///
  /// In en, this message translates to:
  /// **'Personal Concessional (\$)'**
  String get superFieldPersConc;

  /// No description provided for @superFieldPersNonConc.
  ///
  /// In en, this message translates to:
  /// **'Personal Non-Concessional (\$)'**
  String get superFieldPersNonConc;

  /// No description provided for @superFieldDownsizer.
  ///
  /// In en, this message translates to:
  /// **'Downsizer Contribution (\$)'**
  String get superFieldDownsizer;

  /// No description provided for @superFieldGovCo.
  ///
  /// In en, this message translates to:
  /// **'Gov Co-Contribution (\$)'**
  String get superFieldGovCo;

  /// No description provided for @superFieldPaymentsOut.
  ///
  /// In en, this message translates to:
  /// **'Payments Out (-\$)'**
  String get superFieldPaymentsOut;

  /// No description provided for @superFieldInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance Premiums (-\$)'**
  String get superFieldInsurance;

  /// No description provided for @superFieldFixedCosts.
  ///
  /// In en, this message translates to:
  /// **'Fixed Costs / Admin Fees (-\$)'**
  String get superFieldFixedCosts;

  /// No description provided for @superFieldNetTax.
  ///
  /// In en, this message translates to:
  /// **'Net Tax (\$)'**
  String get superFieldNetTax;

  /// No description provided for @superFieldEarnings.
  ///
  /// In en, this message translates to:
  /// **'Investment Earnings (\$)'**
  String get superFieldEarnings;

  /// No description provided for @superFieldWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Benefit (\$, optional)'**
  String get superFieldWithdrawal;

  /// No description provided for @superFieldDeathBenefit.
  ///
  /// In en, this message translates to:
  /// **'Death Benefit (\$)'**
  String get superFieldDeathBenefit;

  /// No description provided for @superFieldTpdBenefit.
  ///
  /// In en, this message translates to:
  /// **'TPD Benefit (\$)'**
  String get superFieldTpdBenefit;

  /// No description provided for @superFieldDeathInsured.
  ///
  /// In en, this message translates to:
  /// **'Death Insured Amount (\$)'**
  String get superFieldDeathInsured;

  /// No description provided for @superFieldTpdInsured.
  ///
  /// In en, this message translates to:
  /// **'TPD Insured Amount (\$)'**
  String get superFieldTpdInsured;

  /// No description provided for @superFieldIncomeProtection.
  ///
  /// In en, this message translates to:
  /// **'Income Protection Payable (\$)'**
  String get superFieldIncomeProtection;

  /// No description provided for @superFieldIpNotes.
  ///
  /// In en, this message translates to:
  /// **'Income Protection Notes (waiting / benefit period)'**
  String get superFieldIpNotes;

  /// No description provided for @superLiveClosingPreview.
  ///
  /// In en, this message translates to:
  /// **'Computed Closing: {closing} • Before Costs: {beforePct} • After Costs: {afterPct}'**
  String superLiveClosingPreview(
    String closing,
    String beforePct,
    String afterPct,
  );

  /// No description provided for @superReconciliationWarning.
  ///
  /// In en, this message translates to:
  /// **'Closing Balance differs from Reported Withdrawal Benefit by {variance}.'**
  String superReconciliationWarning(String variance);

  /// No description provided for @superColDate.
  ///
  /// In en, this message translates to:
  /// **'Statement Date'**
  String get superColDate;

  /// No description provided for @superColOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening Bal'**
  String get superColOpening;

  /// No description provided for @superColPaymentsIn.
  ///
  /// In en, this message translates to:
  /// **'Payments In'**
  String get superColPaymentsIn;

  /// No description provided for @superColPaymentsOut.
  ///
  /// In en, this message translates to:
  /// **'Payments Out'**
  String get superColPaymentsOut;

  /// No description provided for @superColInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get superColInsurance;

  /// No description provided for @superColFixedCosts.
  ///
  /// In en, this message translates to:
  /// **'Fixed Costs'**
  String get superColFixedCosts;

  /// No description provided for @superColNetTax.
  ///
  /// In en, this message translates to:
  /// **'Net Tax'**
  String get superColNetTax;

  /// No description provided for @superColEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get superColEarnings;

  /// No description provided for @superColClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing Bal'**
  String get superColClosing;

  /// No description provided for @superColWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Ben'**
  String get superColWithdrawal;

  /// No description provided for @superColBeforeCosts.
  ///
  /// In en, this message translates to:
  /// **'% Before Costs'**
  String get superColBeforeCosts;

  /// No description provided for @superColAfterCosts.
  ///
  /// In en, this message translates to:
  /// **'% After Costs'**
  String get superColAfterCosts;

  /// No description provided for @superColSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get superColSalary;

  /// No description provided for @superColSalaryPct.
  ///
  /// In en, this message translates to:
  /// **'Salary % Inc'**
  String get superColSalaryPct;

  /// No description provided for @superColBalPct.
  ///
  /// In en, this message translates to:
  /// **'Bal % Inc'**
  String get superColBalPct;

  /// No description provided for @superColAvgPct.
  ///
  /// In en, this message translates to:
  /// **'Avg % Inc'**
  String get superColAvgPct;

  /// No description provided for @superColRollingPct.
  ///
  /// In en, this message translates to:
  /// **'Rolling Avg %'**
  String get superColRollingPct;

  /// No description provided for @superColCagr.
  ///
  /// In en, this message translates to:
  /// **'CAGR %'**
  String get superColCagr;

  /// No description provided for @superColCumulIn.
  ///
  /// In en, this message translates to:
  /// **'Cumul. In'**
  String get superColCumulIn;

  /// No description provided for @superColCumulEarnings.
  ///
  /// In en, this message translates to:
  /// **'Cumul. Earnings'**
  String get superColCumulEarnings;

  /// No description provided for @superColDeathBenefit.
  ///
  /// In en, this message translates to:
  /// **'Death Benefit'**
  String get superColDeathBenefit;

  /// No description provided for @superColTpdBenefit.
  ///
  /// In en, this message translates to:
  /// **'TPD Benefit'**
  String get superColTpdBenefit;

  /// No description provided for @superColIncomeProtection.
  ///
  /// In en, this message translates to:
  /// **'Income Prot.'**
  String get superColIncomeProtection;

  /// No description provided for @superExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Superannuation Statement Summary'**
  String get superExportTitle;

  /// No description provided for @superExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{fund} — {account}'**
  String superExportSubtitle(String fund, String account);

  /// No description provided for @superChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Superannuation Metric Chart'**
  String get superChartTitle;

  /// No description provided for @superChartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select one or more dollar (\$) or percentage (%) metrics to compare over time.'**
  String get superChartSubtitle;

  /// No description provided for @superChartNoData.
  ///
  /// In en, this message translates to:
  /// **'Add or import at least one statement to view dynamic superannuation charts.'**
  String get superChartNoData;

  /// No description provided for @superChartDollarMetrics.
  ///
  /// In en, this message translates to:
  /// **'Dollar Metrics (\$)'**
  String get superChartDollarMetrics;

  /// No description provided for @superChartPercentMetrics.
  ///
  /// In en, this message translates to:
  /// **'Return & Growth Metrics (%)'**
  String get superChartPercentMetrics;

  /// No description provided for @superChartRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get superChartRangeAll;

  /// No description provided for @superChartRange3y.
  ///
  /// In en, this message translates to:
  /// **'3Y'**
  String get superChartRange3y;

  /// No description provided for @superChartRange5y.
  ///
  /// In en, this message translates to:
  /// **'5Y'**
  String get superChartRange5y;

  /// No description provided for @superChartRange10y.
  ///
  /// In en, this message translates to:
  /// **'10Y'**
  String get superChartRange10y;

  /// No description provided for @superMetricClosingBalance.
  ///
  /// In en, this message translates to:
  /// **'Closing Balance'**
  String get superMetricClosingBalance;

  /// No description provided for @superMetricWithdrawalBenefit.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal Benefit'**
  String get superMetricWithdrawalBenefit;

  /// No description provided for @superMetricSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get superMetricSalary;

  /// No description provided for @superMetricPaymentsIn.
  ///
  /// In en, this message translates to:
  /// **'Payments In'**
  String get superMetricPaymentsIn;

  /// No description provided for @superMetricPaymentsOut.
  ///
  /// In en, this message translates to:
  /// **'Payments Out'**
  String get superMetricPaymentsOut;

  /// No description provided for @superMetricInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance Premiums'**
  String get superMetricInsurance;

  /// No description provided for @superMetricFixedCosts.
  ///
  /// In en, this message translates to:
  /// **'Fixed Costs'**
  String get superMetricFixedCosts;

  /// No description provided for @superMetricNetTax.
  ///
  /// In en, this message translates to:
  /// **'Net Tax'**
  String get superMetricNetTax;

  /// No description provided for @superMetricEarnings.
  ///
  /// In en, this message translates to:
  /// **'Investment Earnings'**
  String get superMetricEarnings;

  /// No description provided for @superMetricCumulIn.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Payments In'**
  String get superMetricCumulIn;

  /// No description provided for @superMetricCumulEarnings.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Earnings'**
  String get superMetricCumulEarnings;

  /// No description provided for @superMetricDeathBenefit.
  ///
  /// In en, this message translates to:
  /// **'Death Benefit'**
  String get superMetricDeathBenefit;

  /// No description provided for @superMetricTpdBenefit.
  ///
  /// In en, this message translates to:
  /// **'TPD Benefit'**
  String get superMetricTpdBenefit;

  /// No description provided for @superMetricIncomeProtection.
  ///
  /// In en, this message translates to:
  /// **'Income Protection'**
  String get superMetricIncomeProtection;

  /// No description provided for @superMetricReturnBefore.
  ///
  /// In en, this message translates to:
  /// **'Return % Before Costs'**
  String get superMetricReturnBefore;

  /// No description provided for @superMetricReturnAfter.
  ///
  /// In en, this message translates to:
  /// **'Return % After Costs'**
  String get superMetricReturnAfter;

  /// No description provided for @superMetricBalanceGrowth.
  ///
  /// In en, this message translates to:
  /// **'Balance Growth %'**
  String get superMetricBalanceGrowth;

  /// No description provided for @superMetricAllTimeAvg.
  ///
  /// In en, this message translates to:
  /// **'All-Time Avg %'**
  String get superMetricAllTimeAvg;

  /// No description provided for @superMetricRollingAvg.
  ///
  /// In en, this message translates to:
  /// **'Rolling Avg %'**
  String get superMetricRollingAvg;

  /// No description provided for @superMetricCagr.
  ///
  /// In en, this message translates to:
  /// **'CAGR %'**
  String get superMetricCagr;

  /// No description provided for @superMetricSalaryGrowth.
  ///
  /// In en, this message translates to:
  /// **'Salary Growth %'**
  String get superMetricSalaryGrowth;

  /// No description provided for @superInactiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get superInactiveBadge;

  /// No description provided for @superShowInactiveAccounts.
  ///
  /// In en, this message translates to:
  /// **'Show inactive accounts'**
  String get superShowInactiveAccounts;

  /// No description provided for @superChipTaxFree.
  ///
  /// In en, this message translates to:
  /// **'Tax-Free: {amount}'**
  String superChipTaxFree(String amount);

  /// No description provided for @superChipTaxable.
  ///
  /// In en, this message translates to:
  /// **'Taxable: {amount}'**
  String superChipTaxable(String amount);

  /// No description provided for @superNomExpiryBeforeEffective.
  ///
  /// In en, this message translates to:
  /// **'Expiry date must be on or after effective date.'**
  String get superNomExpiryBeforeEffective;

  /// No description provided for @superNomSyncThreeYears.
  ///
  /// In en, this message translates to:
  /// **'Set +3 yrs'**
  String get superNomSyncThreeYears;

  /// No description provided for @superStrategyDuplicateCategory.
  ///
  /// In en, this message translates to:
  /// **'Each investment category can only appear once.'**
  String get superStrategyDuplicateCategory;

  /// No description provided for @superStrategyDeleted.
  ///
  /// In en, this message translates to:
  /// **'Investment strategy deleted.'**
  String get superStrategyDeleted;

  /// No description provided for @superStmtDuplicateDateWarning.
  ///
  /// In en, this message translates to:
  /// **'A statement dated {date} already exists for this account. Saving will add another entry on the same date.'**
  String superStmtDuplicateDateWarning(String date);

  /// No description provided for @superStmtApplyBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Use breakdown sum ({amount})'**
  String superStmtApplyBreakdown(String amount);

  /// No description provided for @superStmtBreakdownMismatch.
  ///
  /// In en, this message translates to:
  /// **'Breakdown totals {breakdown}, which differs from Payments In ({paymentsIn}).'**
  String superStmtBreakdownMismatch(String breakdown, String paymentsIn);

  /// No description provided for @superStmtSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get superStmtSortNewest;

  /// No description provided for @superStmtSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get superStmtSortOldest;

  /// No description provided for @superStmtAllYears.
  ///
  /// In en, this message translates to:
  /// **'All Years'**
  String get superStmtAllYears;

  /// No description provided for @superEmptyImportHint.
  ///
  /// In en, this message translates to:
  /// **'Add your first superannuation account to enter statements or import historical rows from Superannuation Statement Summary.xlsx or CSV.'**
  String get superEmptyImportHint;

  /// No description provided for @dashboardSuperCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Superannuation'**
  String get dashboardSuperCardTitle;

  /// No description provided for @dashboardSuperEmpty.
  ///
  /// In en, this message translates to:
  /// **'No superannuation accounts recorded yet.'**
  String get dashboardSuperEmpty;

  /// No description provided for @dashboardSuperAccountsSummary.
  ///
  /// In en, this message translates to:
  /// **'{accounts, plural, =1{1 account} other{{accounts} accounts}} • {statements, plural, =0{0 statements} =1{1 statement} other{{statements} statements}}'**
  String dashboardSuperAccountsSummary(int accounts, int statements);

  /// No description provided for @dashboardSuperNominationAlerts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 nomination alert} other{{count} nomination alerts}}'**
  String dashboardSuperNominationAlerts(int count);

  /// No description provided for @dashboardSuperNominationsOk.
  ///
  /// In en, this message translates to:
  /// **'Nominations up to date'**
  String get dashboardSuperNominationsOk;

  /// No description provided for @dashboardSuperLastStatement.
  ///
  /// In en, this message translates to:
  /// **'Last statement: {date}'**
  String dashboardSuperLastStatement(String date);

  /// No description provided for @dashboardElectricityCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Electricity Usage & Cost'**
  String get dashboardElectricityCardTitle;

  /// No description provided for @dashboardElectricityFyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No electricity bills recorded for {fyLabel} yet.'**
  String dashboardElectricityFyEmpty(String fyLabel);

  /// No description provided for @dashboardElectricityFyBillsSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 bill in {fyLabel}} other{{count} bills in {fyLabel}}}'**
  String dashboardElectricityFyBillsSummary(int count, String fyLabel);

  /// No description provided for @dashboardElectricityLastBillEnd.
  ///
  /// In en, this message translates to:
  /// **'Last bill end: {date}'**
  String dashboardElectricityLastBillEnd(String date);

  /// No description provided for @dashboardOpenElectricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity Tracker'**
  String get dashboardOpenElectricity;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'AU':
            return AppLocalizationsEnAu();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
