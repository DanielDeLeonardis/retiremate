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

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Australian Retirement Planning & Management'**
  String get appSubtitle;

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
  /// **'Superannuation, Shares, Revenue & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.'**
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

  /// No description provided for @moneySubRevExp.
  ///
  /// In en, this message translates to:
  /// **'Revenue & Expense Tracker'**
  String get moneySubRevExp;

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

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;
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
