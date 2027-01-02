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
      'Superannuation, Shares, Income & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.';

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
  String get moneySubIncExp => 'Income & Expense Tracker';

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
  String get incExpTitle => 'Income & Expense Tracker';

  @override
  String get incExpTabLedger => 'Transactions';

  @override
  String get incExpTabImport => 'Import & Review';

  @override
  String get incExpTabReports => 'Summaries & Tax';

  @override
  String get incExpTabRules => 'Reference & Rules';

  @override
  String get incExpAddTransaction => 'Add Transaction';

  @override
  String get incExpEditTransaction => 'Edit Transaction';

  @override
  String get incExpDeleteTransaction => 'Delete transaction';

  @override
  String incExpBulkMoveButton(int count) {
    return 'Move Selected ($count)';
  }

  @override
  String get incExpBulkMoveTitle => 'Move Selected Transactions to Service';

  @override
  String incExpBulkMoveSuccess(int count, String service) {
    return 'Moved $count transactions to $service.';
  }

  @override
  String get incExpCopyPeriodButton => 'Copy Period';

  @override
  String get incExpCopyPeriodTitle => 'Copy Transactions to Another Month';

  @override
  String get incExpCopySourceMonth => 'Source Month (YYYYMM)';

  @override
  String get incExpCopyTargetYear => 'Target Year';

  @override
  String get incExpCopyTargetMonth => 'Target Month (1-12)';

  @override
  String incExpCopySuccess(int count) {
    return 'Copied $count transactions.';
  }

  @override
  String get incExpFilterSearchHint =>
      'Search supplier, service, account, description...';

  @override
  String get incExpFilterAllMonths => 'All Months';

  @override
  String get incExpFilterAllServices => 'All Services';

  @override
  String get incExpFilterAllAccounts => 'All Accounts';

  @override
  String get incExpFilterClear => 'Clear Filters';

  @override
  String get incExpTagCash => 'Cash';

  @override
  String get incExpTagInvestment => 'Investment';

  @override
  String get incExpTagTax => 'Tax';

  @override
  String get incExpTagDiscretionary => 'Discretionary';

  @override
  String get incExpColDatePaid => 'Date Paid';

  @override
  String get incExpColDateIssued => 'Date Issued';

  @override
  String get incExpColDateApplied => 'Date Applied';

  @override
  String get incExpColYearMonth => 'YYYYMM';

  @override
  String get incExpColTaxYear => 'Tax Year';

  @override
  String get incExpColAccount => 'Account';

  @override
  String get incExpColSupplier => 'Supplier';

  @override
  String get incExpColProvider => 'Provider';

  @override
  String get incExpColService => 'Service';

  @override
  String get incExpColRefNum => 'Ref #';

  @override
  String get incExpColDescription => 'Description';

  @override
  String get incExpColAmount => 'Amount';

  @override
  String get incExpColTags => 'Tags';

  @override
  String get incExpColActions => 'Actions';

  @override
  String get incExpNoTransactions =>
      'No transactions match the current filters. Add a transaction or import a NAB CSV statement or Expenses.xlsx workbook.';

  @override
  String get incExpKpiIncome => 'Total Income';

  @override
  String get incExpKpiExpenses => 'Total Expenses';

  @override
  String get incExpKpiNet => 'Net Cash Flow';

  @override
  String get incExpFieldDatePaid => 'Date Paid (dd/MM/yyyy)';

  @override
  String get incExpFieldDateIssued => 'Date Issued (optional, dd/MM/yyyy)';

  @override
  String get incExpFieldAccount => 'Account';

  @override
  String get incExpFieldSupplier => 'Supplier';

  @override
  String get incExpFieldProvider => 'Provider (optional)';

  @override
  String get incExpFieldService => 'Service';

  @override
  String get incExpFieldRefNum => 'Reference Number (optional)';

  @override
  String get incExpFieldDescription => 'Description (optional)';

  @override
  String get incExpFieldAmount => 'Amount (Income +, Expense -)';

  @override
  String get incExpValidationAmount => 'Enter a valid non-zero amount.';

  @override
  String get incExpTransactionSaved => 'Transaction saved.';

  @override
  String get incExpNoneOption => 'None';

  @override
  String get incExpImportStatementsTitle =>
      'Bank Statement Processing (NAB CSV)';

  @override
  String get incExpImportStatementsSubtitle =>
      'Import NAB CSV files into a staging review queue, refine rules, re-run idempotently, and commit when verified.';

  @override
  String get incExpPeriodStart => 'Period Start (dd/MM/yyyy)';

  @override
  String get incExpPeriodEnd => 'Period End (dd/MM/yyyy)';

  @override
  String get incExpPickNabCsv => 'Import NAB CSV(s)';

  @override
  String get incExpRerunPeriod => 'Re-Run Rules';

  @override
  String get incExpCommitPeriod => 'Commit Period';

  @override
  String get incExpLegacyImportTitle => 'Historical & Legacy Data Imports';

  @override
  String get incExpImportExpensesXlsx => 'Import Expenses.xlsx';

  @override
  String get incExpImportRefDataCsv => 'Import ref_data CSV(s)';

  @override
  String incExpImportCompleted(int imported, int read, int skipped) {
    return 'Imported $imported of $read rows ($skipped skipped).';
  }

  @override
  String incExpAutoSplitNotice(String services) {
    return 'Auto-split services created: $services';
  }

  @override
  String incExpCommitSuccess(int count) {
    return 'Committed $count transactions and finalised period.';
  }

  @override
  String get incExpRerunSuccess =>
      'Re-ran processing rules cleanly on staged batch.';

  @override
  String get incExpReviewFilterAll => 'Staged Final';

  @override
  String get incExpReviewFilterUnmapped => 'Unmapped';

  @override
  String get incExpReviewFilterDropped => 'Dropped';

  @override
  String get incExpStatusUnmapped => 'Unmapped';

  @override
  String get incExpStatusDropped => 'Dropped';

  @override
  String get incExpStatusSplit => 'Split';

  @override
  String get incExpStatusReady => 'Ready';

  @override
  String get incExpNoStagedPeriod =>
      'No bank statement period staged yet. Choose a period and import one or more NAB CSV statements above.';

  @override
  String get incExpPeriodStatusFinalised => 'Finalised';

  @override
  String get incExpPeriodStatusInReview => 'In Review';

  @override
  String get incExpReportMonthSummary => 'Month Summary';

  @override
  String get incExpReportFySummary => 'Financial Year Summary';

  @override
  String get incExpReportAccountSummary => 'Account Summary';

  @override
  String get incExpReportTax => 'Tax Report';

  @override
  String get incExpExportCsv => 'Export CSV';

  @override
  String get incExpExportPdf => 'Export PDF';

  @override
  String get incExpExportExcel => 'Export Excel';

  @override
  String incExpExportSaved(String fileName) {
    return 'Exported $fileName.';
  }

  @override
  String get incExpExportCancelled => 'Report export cancelled.';

  @override
  String get incExpTotalLabel => 'Total';

  @override
  String get incExpTaxYearLabel => 'Australian Financial Year';

  @override
  String get incExpTaxInvestmentSection => 'Investment';

  @override
  String get incExpTaxNonInvestmentSection => 'Non-Investment';

  @override
  String incExpTaxServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count txns',
      one: '1 txn',
    );
    return '$_temp0';
  }

  @override
  String get incExpTaxNoItems =>
      'No tax-tagged transactions recorded for this section in the selected financial year.';

  @override
  String get incExpNoReportData =>
      'No transactions match the current report filters.';

  @override
  String get incExpSectionAccounts => 'Accounts';

  @override
  String get incExpSectionSuppliers => 'Suppliers';

  @override
  String get incExpSectionProviders => 'Providers';

  @override
  String get incExpSectionServices => 'Services (Shared with Budget)';

  @override
  String get incExpSectionDropRules => 'Drop Transaction Rules';

  @override
  String get incExpSectionMappingRules => 'Transaction Mapping Rules';

  @override
  String get incExpSectionSplitRules => 'Transaction Split Rules';

  @override
  String get incExpAddAccount => 'Add Account';

  @override
  String get incExpAddSupplier => 'Add Supplier';

  @override
  String get incExpAddProvider => 'Add Provider';

  @override
  String get incExpAddService => 'Add Service';

  @override
  String get incExpAddDropRule => 'Add Drop Rule';

  @override
  String get incExpAddMappingRule => 'Add Mapping Rule';

  @override
  String get incExpAccountNumber => 'Account Number';

  @override
  String get incExpAccountName => 'Account Name';

  @override
  String get incExpInstitution => 'Institution';

  @override
  String get incExpNameLabel => 'Name';

  @override
  String get incExpTransactionTypePattern => 'Transaction Type Pattern';

  @override
  String get incExpCategoryPattern => 'Category Pattern (optional)';

  @override
  String get incExpMatchModeLabel => 'Match Mode';

  @override
  String get incExpDetailsPattern => 'Transaction Details Pattern';

  @override
  String get incExpMerchantPattern => 'Merchant Name Pattern';

  @override
  String get incExpPriorityLabel => 'Priority (lower runs first)';

  @override
  String get incExpReferenceInUseError =>
      'Cannot delete while referenced by existing transactions or rules.';

  @override
  String get incExpQuickCreateRule => 'Create Rule';

  @override
  String incExpShowingCount(int shown, int total) {
    return 'Showing $shown of $total transactions';
  }

  @override
  String get incExpDetailsTitle => 'Transaction Details';

  @override
  String get incExpViewDetails => 'View details';

  @override
  String get incExpColAccountNumber => 'Account #';

  @override
  String get incExpSelectMonthsTitle => 'Filter by Months (YYYYMM)';

  @override
  String incExpMonthsSelectedCount(int count) {
    return '$count months';
  }

  @override
  String get incExpSelectAll => 'Select All';

  @override
  String get incExpClearSelection => 'Clear';

  @override
  String get incExpApplyFilter => 'Apply';

  @override
  String get incExpMonthStartLabel => 'Month Start';

  @override
  String get incExpMonthEndLabel => 'Month End';

  @override
  String get incExpPresetCurrentFy => 'Current Financial Year';

  @override
  String get incExpPresetCurrentCalendar => 'Current Calendar Year';

  @override
  String get incExpFyFilterLabel => 'Financial Years';

  @override
  String incExpFySelectedCount(int count) {
    return '$count financial years';
  }

  @override
  String get incExpFyLatestSix => 'Latest 6';

  @override
  String get commonDone => 'Done';

  @override
  String get incExpSortButton => 'Sort';

  @override
  String incExpSortButtonCount(int count) {
    return 'Sort ($count)';
  }

  @override
  String get incExpSortDialogTitle => 'Sort Transactions';

  @override
  String get incExpSortAddLevel => 'Add Sort Field';

  @override
  String get incExpSortReset => 'Reset';

  @override
  String get incExpSortAscending => 'Ascending';

  @override
  String get incExpSortDescending => 'Descending';

  @override
  String get incExpSortLevelLabel => 'Sort by';

  @override
  String get incExpSortThenByLabel => 'Then by';

  @override
  String get incExpSortMoveUp => 'Move up';

  @override
  String get incExpSortMoveDown => 'Move down';

  @override
  String get incExpSortRemoveLevel => 'Remove';

  @override
  String get incExpEditAccount => 'Edit Account';

  @override
  String get incExpAccountClosedBadge => 'Closed';

  @override
  String get incExpAccountClosedLabel => 'Account is closed';

  @override
  String get incExpAccountClosedSubtitle =>
      'Exclude from active statement balance checks while retaining historical transactions.';

  @override
  String get incExpMarkAccountClosed => 'Flag account as closed';

  @override
  String get incExpReopenAccount => 'Reopen account';

  @override
  String incExpTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: '0 transactions',
    );
    return '$_temp0';
  }

  @override
  String incExpCannotDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions are',
      one: '1 transaction is',
    );
    return 'Cannot delete while $_temp0 linked.';
  }

  @override
  String get incExpMergeButton => 'Merge';

  @override
  String incExpMergeTitle(String entity) {
    return 'Merge $entity';
  }

  @override
  String get incExpMergeTargetLabel => 'Keep (Merge Into)';

  @override
  String get incExpMergeSourcesLabel =>
      'Select one or more to merge and remove';

  @override
  String get incExpMergeSearchHint => 'Filter list...';

  @override
  String incExpMergePreview(int sources, String target, int transactions) {
    return 'Merge $sources selected into \"$target\" ($transactions transactions will be reassigned).';
  }

  @override
  String incExpMergeSuccess(int sources, String target, int transactions) {
    return 'Merged $sources into \"$target\" ($transactions transactions updated).';
  }

  @override
  String get incExpMergeEmptySources => 'No other items available to merge.';

  @override
  String get incExpAddSplitRule => 'Add Split Rule';

  @override
  String get incExpEditSplitRule => 'Edit Split Rule';

  @override
  String get incExpSplitNeedMappingRule =>
      'Create at least one Transaction Mapping Rule before adding a split rule.';

  @override
  String get incExpSplitParentRule => 'Parent Mapping Rule';

  @override
  String get incExpSplitMatchAmount => 'Match Amount (Income +, Expense -)';

  @override
  String get incExpSplitTolerance => 'Tolerance (AUD)';

  @override
  String get incExpSplitActiveLabel => 'Rule is active';

  @override
  String get incExpSplitInactiveBadge => 'Inactive';

  @override
  String get incExpSplitLinesHeading => 'Split Lines';

  @override
  String get incExpSplitAddLine => 'Add Split Line';

  @override
  String incExpSplitLineLabel(int index) {
    return 'Line $index';
  }

  @override
  String get incExpSplitUseRuleDefault => 'Use mapping rule default';

  @override
  String get incExpSplitLineAmount => 'Split Amount (Income +, Expense -)';

  @override
  String get incExpSplitLineDescription => 'Description Override (optional)';

  @override
  String get incExpSplitLineSupplier => 'Supplier Override (optional)';

  @override
  String incExpSplitLinesSum(String total) {
    return 'Lines total: $total';
  }

  @override
  String get incExpValidationNonNegative => 'Enter a valid number (>= 0).';

  @override
  String get incExpValidationNumber => 'Enter a valid number.';

  @override
  String get incExpEditMappingRule => 'Edit Mapping Rule';

  @override
  String get incExpAccountNumberPattern => 'Account Number Pattern (optional)';

  @override
  String get incExpFieldAccountOptional => 'Account (optional)';

  @override
  String get incExpStep1Title => 'Step 1 — Select Period & NAB CSV File(s)';

  @override
  String get incExpStep1Hint =>
      'You can select one or more NAB CSV statement files at once (for example, bank and credit card accounts). Only transactions within the start and end dates are staged for review — nothing is added to your Transactions ledger until you commit in Step 3.';

  @override
  String get incExpStep2Title =>
      'Step 2 — Review Staged Transactions & Refine Rules';

  @override
  String get incExpStep2Hint =>
      'Check unmapped or dropped rows below. Click Create Rule on any unmapped row to map it and automatically re-run rules, or click Re-Run Rules after editing rules in Reference & Rules.';

  @override
  String get incExpStep3Title => 'Step 3 — Commit to Transactions Ledger';

  @override
  String incExpStep3ReadyHint(int count, int dropped) {
    return 'Ready to commit $count staged transactions ($dropped dropped excluded) to your Transactions ledger.';
  }

  @override
  String incExpStep3UnmappedWarning(int unmapped) {
    String _temp0 = intl.Intl.pluralLogic(
      unmapped,
      locale: localeName,
      other: '$unmapped transactions are',
      one: '1 transaction is',
    );
    return '$_temp0 still unmapped and will be assigned to Unknown if committed now.';
  }

  @override
  String get incExpStep3FinalisedHint =>
      'This period is finalised — its transactions have already been committed to your Transactions ledger.';

  @override
  String get incExpStagedPeriodsLabel => 'Staged Periods';

  @override
  String get incExpFilterDescAll =>
      'Showing all non-dropped transactions that will be added to your Transactions ledger when committed.';

  @override
  String get incExpFilterDescUnmapped =>
      'Showing transactions with no matching mapping rule. Click Create Rule on a row to map it and re-run.';

  @override
  String get incExpFilterDescDropped =>
      'Showing internal transfers or notices matched by a Drop Rule — excluded when committing.';

  @override
  String incExpNabFilesLoaded(int fileCount, String fileNames, String summary) {
    String _temp0 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount CSV files',
      one: '1 CSV file',
    );
    return 'Loaded $_temp0 ($fileNames): $summary';
  }

  @override
  String get incExpLegacyImportSubtitle =>
      'One-off migration tools for existing spreadsheets and rule CSVs. Unlike NAB CSV statements, these import directly without staging.';

  @override
  String get incExpLegacyExpensesHint =>
      'Select a single Expenses.xlsx workbook (Transactions worksheet). Legacy signs are converted automatically (Income +, Expenses -), blank references map to Unknown, and rows are imported directly into your Transactions ledger.';

  @override
  String get incExpLegacyRefDataHint =>
      'Select one or more ref_data CSV files at once (account_mapping.csv, date_processed.csv, drop_transaction_mapping.csv, transaction_mapping.csv, transaction_split_mapping.csv). Files are matched automatically by filename and loaded into Reference & Rules.';

  @override
  String incExpRefDataRecognised(String files) {
    return 'Matched files: $files';
  }

  @override
  String incExpRefDataUnrecognised(String files) {
    return 'Skipped unrecognised CSV(s): $files';
  }

  @override
  String get incExpNoRowsInFilter =>
      'No staged transactions match this filter.';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClearSearch => 'Clear search';

  @override
  String get incExpShowFilters => 'Show filters';

  @override
  String get incExpHideFilters => 'Hide filters';

  @override
  String get timeDecreaseAge => 'Decrease age';

  @override
  String get timeIncreaseAge => 'Increase age';

  @override
  String get commonPickDateTooltip => 'Select date';

  @override
  String get commonConfirmDeleteTitle => 'Confirm Delete';

  @override
  String commonConfirmDeleteMessage(String item) {
    return 'Delete \"$item\"? This action cannot be undone.';
  }

  @override
  String get commonDuplicateEntryError =>
      'An entry with this value already exists.';

  @override
  String incExpFyLabel(int year) {
    return '30 June $year';
  }

  @override
  String get incExpEditDropRule => 'Edit Drop Rule';

  @override
  String incExpRulePriorityBadge(int priority) {
    return 'P$priority';
  }

  @override
  String incExpRuleAccountPrefix(String value) {
    return 'Account: $value';
  }

  @override
  String incExpRuleAccountNumPrefix(String value) {
    return 'Account #: $value';
  }

  @override
  String incExpRuleDetailsPrefix(String value) {
    return 'Details: $value';
  }

  @override
  String incExpRuleMerchantPrefix(String value) {
    return 'Merchant: $value';
  }

  @override
  String incExpRuleProviderPrefix(String value) {
    return 'Provider: $value';
  }

  @override
  String incExpSplitRuleFallbackLabel(int id) {
    return 'Rule #$id';
  }

  @override
  String get incExpTaxExportSection => 'Section';

  @override
  String incExpTaxExportSubtotal(String section) {
    return '$section Subtotal';
  }

  @override
  String get incExpTaxExportGrandTotal => 'Grand Total';

  @override
  String incExpTaxExportSubtitle(String fyLabel) {
    return 'Australian Financial Year ending $fyLabel';
  }

  @override
  String incExpTaxFilteredTotal(String filtered, String total) {
    return 'Filtered: $filtered of $total';
  }

  @override
  String get incExpDiscardPeriodButton => 'Discard Period';

  @override
  String get incExpDiscardPeriodConfirm =>
      'Discard this uncommitted staged period and its raw rows? Committed transactions are not affected.';

  @override
  String get incExpDiscardPeriodSuccess => 'Discarded staged period.';

  @override
  String get incExpCommitConfirmTitle => 'Commit Staged Period';

  @override
  String incExpCommitConfirmMessage(int count, int dropped) {
    return 'Commit $count transactions to your Transactions ledger and finalise this period? ($dropped dropped excluded).';
  }

  @override
  String incExpCommitConfirmUnmapped(int unmapped) {
    return 'Warning: $unmapped unmapped transactions will be assigned to Unknown.';
  }

  @override
  String get incExpEditStagedTitle => 'Edit Staged Transaction';

  @override
  String get incExpEomBalancesHeading => 'End-of-Month Account Balances';

  @override
  String get incExpRefSearchHint => 'Filter by name or pattern...';

  @override
  String get incExpRefSortName => 'Name (A–Z)';

  @override
  String get incExpRefSortMostTxns => 'Most Transactions';

  @override
  String get incExpRefSortUnused => 'Unused First';

  @override
  String get incExpShowClosedAccounts => 'Show closed accounts';

  @override
  String get dashboardCashFlowCardTitle => 'Current FY Cash Flow';

  @override
  String dashboardCashFlowEmpty(String fyLabel) {
    return 'No transactions recorded for $fyLabel yet.';
  }

  @override
  String dashboardCashFlowTxnCount(int count, String fyLabel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: '0 transactions',
    );
    return '$_temp0 in $fyLabel';
  }

  @override
  String dashboardSchedulesEffective(int year) {
    return 'Statutory rates effective through $year';
  }

  @override
  String get moneyActiveModulesTitle => 'Available Modules';

  @override
  String get moneyUpcomingModulesTitle => 'Upcoming Modules';

  @override
  String moneyIncExpLiveSummary(int count, String net) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: 'No transactions yet',
    );
    return '$_temp0 • Current FY Net: $net';
  }

  @override
  String get timeActuarialScalingNote =>
      'Actuarial mortality scaling differs slightly from a straight factor sum.';

  @override
  String glossaryResultCount(int shown, int total) {
    return 'Showing $shown of $total topics';
  }

  @override
  String settingsLastBackupLabel(String date) {
    return 'Last backup exported: $date';
  }

  @override
  String get settingsNoBackupYet => 'No JSON backup exported yet.';

  @override
  String settingsLocalDataSummary(
    int transactions,
    int snapshots,
    int bills,
    int superAccounts,
    int superStatements,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      transactions,
      locale: localeName,
      other: '$transactions transactions',
      one: '1 transaction',
    );
    String _temp1 = intl.Intl.pluralLogic(
      snapshots,
      locale: localeName,
      other: '$snapshots longevity snapshots',
      one: '1 longevity snapshot',
    );
    String _temp2 = intl.Intl.pluralLogic(
      bills,
      locale: localeName,
      other: '$bills electricity bills',
      one: '1 electricity bill',
    );
    String _temp3 = intl.Intl.pluralLogic(
      superAccounts,
      locale: localeName,
      other: '$superAccounts super accounts',
      one: '1 super account',
    );
    String _temp4 = intl.Intl.pluralLogic(
      superStatements,
      locale: localeName,
      other: '$superStatements super statements',
      one: '1 super statement',
    );
    return '$_temp0 • $_temp1 • $_temp2 • $_temp3 • $_temp4';
  }

  @override
  String moneyElecLiveSummary(int count, String net) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
      zero: 'No bills recorded yet',
    );
    return '$_temp0 • Net Cost: $net';
  }

  @override
  String get elecTabBills => 'Bills';

  @override
  String get elecTabSummary => 'FY Summary';

  @override
  String get elecTabCharts => 'Trends & Charts';

  @override
  String get elecAddBill => 'Add Bill';

  @override
  String get elecEditBill => 'Edit Bill';

  @override
  String get elecDeleteBill => 'Delete Bill';

  @override
  String get elecBillSaved => 'Electricity bill saved.';

  @override
  String get elecBillDeleted => 'Electricity bill deleted.';

  @override
  String get elecImportXlsx => 'Import Expenses.xlsx';

  @override
  String get elecImportCsv => 'Import CSV';

  @override
  String elecImportResult(int imported, int read, int skipped) {
    return 'Imported $imported of $read electricity bills ($skipped skipped).';
  }

  @override
  String get elecNoBills =>
      'No electricity bills recorded yet. Add a bill or import the Electricity worksheet from Expenses.xlsx.';

  @override
  String get elecNoSummaryData =>
      'Add or import electricity bills to view the Australian Financial Year summary.';

  @override
  String get elecNoChartData =>
      'Add or import electricity bills to view seasonal daily cost and solar offset trends.';

  @override
  String get elecKpiBills => 'Bills';

  @override
  String get elecKpiTotalDays => 'Total Days';

  @override
  String get elecKpiTotalCharges => 'Total Charges';

  @override
  String get elecKpiSolarExport => 'Solar Export';

  @override
  String get elecKpiNetPaid => 'Total Paid (Net)';

  @override
  String get elecKpiAvgPerDay => 'Avg Cost / Day';

  @override
  String get elecFilterAllYears => 'All Financial Years';

  @override
  String get elecFieldStartDate => 'Start Date (dd/MM/yyyy)';

  @override
  String get elecFieldEndDate => 'End Date (dd/MM/yyyy)';

  @override
  String get elecFieldRetailer => 'Retailer (optional)';

  @override
  String get elecFieldPlanName => 'Plan Name (optional)';

  @override
  String get elecFieldPeak => 'Peak Charge (\$)';

  @override
  String get elecFieldOffPeak => 'Off-Peak Charge (\$)';

  @override
  String get elecFieldShoulder => 'Shoulder Charge (\$, optional)';

  @override
  String get elecFieldDailySupply => 'Daily Supply Charge (\$)';

  @override
  String get elecFieldSolarExport => 'Solar Export Credit (-\$)';

  @override
  String get elecFieldBillRelief => 'Government Bill Relief (-\$)';

  @override
  String get elecFieldCreditNonBillable => 'Credit Non-Billable Period (-\$)';

  @override
  String get elecFieldReversedCharge => 'Reversed Charge (-\$)';

  @override
  String get elecFieldPeakKwh => 'Peak Usage (kWh, optional)';

  @override
  String get elecFieldOffPeakKwh => 'Off-Peak Usage (kWh, optional)';

  @override
  String get elecFieldShoulderKwh => 'Shoulder Usage (kWh, optional)';

  @override
  String get elecFieldSolarKwh => 'Solar Export (kWh, optional)';

  @override
  String get elecFieldNotes => 'Notes (optional)';

  @override
  String get elecSectionDatesMeta => 'Billing Period & Plan';

  @override
  String get elecSectionCharges => 'Charges (positive \$)';

  @override
  String get elecSectionCredits =>
      'Solar & Credits (entered as negative or positive credit)';

  @override
  String get elecSectionUsageKwh => 'Optional Usage (kWh)';

  @override
  String get elecValidationEndBeforeStart =>
      'End date must be on or after start date.';

  @override
  String get elecValidationInvalidNumber => 'Enter a valid number.';

  @override
  String get elecSplitPreviewTitle => 'Cross-30 June Pro-Rata Split Preview';

  @override
  String elecSplitPreviewSubtitle(int days, int count) {
    return 'This $days-day bill spans multiple Australian Financial Years and will automatically split into $count linked segments reconciling to \$0.00 variance.';
  }

  @override
  String elecSplitSegmentSummary(
    String fyLabel,
    String start,
    String end,
    int days,
    String charges,
    String net,
  ) {
    return '$fyLabel: $start – $end ($days days) • Charges $charges • Net $net';
  }

  @override
  String elecSplitBadge(int count) {
    return 'Split across $count FYs';
  }

  @override
  String elecLiveTotalsSummary(
    int days,
    String charges,
    String afterSolar,
    String net,
    String perDay,
  ) {
    return '$days days • Charges $charges • After Solar $afterSolar • Net $net ($perDay/day)';
  }

  @override
  String get elecColStartDate => 'Start Date';

  @override
  String get elecColEndDate => 'End Date';

  @override
  String get elecColPlan => 'Retailer / Plan';

  @override
  String get elecColUsage => 'Usage (kWh)';

  @override
  String get elecColTaxYear => 'Tax Year';

  @override
  String get elecColDays => 'Total Days';

  @override
  String get elecColPeak => 'Peak';

  @override
  String get elecColOffPeak => 'Off-Peak';

  @override
  String get elecColShoulder => 'Shoulder';

  @override
  String get elecColDailySupply => 'Daily Supply';

  @override
  String get elecColTotalCharges => 'Total Charges';

  @override
  String get elecColSolarExport => 'Solar Export';

  @override
  String get elecColAfterSolar => 'After Solar';

  @override
  String get elecColBillRelief => 'Bill Relief';

  @override
  String get elecColCreditNonBillable => 'Non-Billable Credit';

  @override
  String get elecColReversedCharge => 'Reversed Charge';

  @override
  String get elecColTotalPaid => 'Total Paid';

  @override
  String get elecColAvgCostPerDay => 'Avg Cost/Day';

  @override
  String get elecColAvgChargePerDay => 'Avg Charge/Day';

  @override
  String get elecColAvgAfterSolarPerDay => 'Avg After Solar/Day';

  @override
  String get elecColAvgSolarPerDay => 'Avg Solar/Day';

  @override
  String get elecSummaryTitle =>
      'Electricity Summary by Australian Financial Year';

  @override
  String get elecSummaryTotalResult => 'Total Result';

  @override
  String get elecExportSubtitle =>
      'Grouped by Australian Financial Year (1 July – 30 June)';

  @override
  String get elecChartDailyTitle =>
      'Seasonal Daily Charges, Solar Offset & Net Cost (\$/day)';

  @override
  String get elecChartDailySubtitle =>
      'Compare daily grid charges, solar export credits, and net daily cost across billing periods.';

  @override
  String get elecChartFyTitle =>
      'Annual Electricity Cost Breakdown by Financial Year (\$)';

  @override
  String get elecChartFySubtitle =>
      'Total grid charges vs solar export offset and net amount paid per Australian Financial Year.';

  @override
  String get elecLegendChargesDay => 'Charges / day';

  @override
  String get elecLegendAfterSolarDay => 'After Solar / day';

  @override
  String get elecLegendNetDay => 'Net Cost / day';

  @override
  String get elecLegendSolarDay => 'Solar Export / day';

  @override
  String get elecLegendTotalCharges => 'Total Charges';

  @override
  String get elecLegendSolarOffset => 'Solar Offset';

  @override
  String get elecLegendNetPaid => 'Net Paid';

  @override
  String elecUsageBadge(String usage, String solar) {
    return '$usage kWh used • $solar kWh exported';
  }

  @override
  String dashboardRatesStaleHint(int year) {
    return 'Bundled rates may need updating for $year.';
  }

  @override
  String get timeBmiApplied => 'BMI Applied';

  @override
  String get incExpRefSectionServicesChip => 'Services';

  @override
  String get incExpFilterSearchHintShort => 'Search...';

  @override
  String get elecValidationNonNegative => 'Enter 0 or a positive number.';

  @override
  String get elecCreditsHelper =>
      'Credits may be entered as positive or negative values; RetireMate stores them as negative offsets.';

  @override
  String get elecOverlapWarningTitle => 'Overlapping billing period detected';

  @override
  String elecOverlapWarningBody(String start, String end) {
    return 'Overlaps existing bill $start – $end. Saving will include both periods in FY totals.';
  }

  @override
  String elecFyShortLabel(int year) {
    return 'FY $year';
  }

  @override
  String elecChartTooltipPerDay(String series, String amount) {
    return '$series: $amount/day';
  }

  @override
  String get elecSearchHint => 'Search retailer, plan, or notes...';

  @override
  String get elecSortLabel => 'Sort by';

  @override
  String get elecSortDateDesc => 'Date (Newest first)';

  @override
  String get elecSortDateAsc => 'Date (Oldest first)';

  @override
  String get elecSortPaidDesc => 'Total Paid (Highest)';

  @override
  String get elecSortPaidAsc => 'Total Paid (Lowest)';

  @override
  String get elecSortAvgDayDesc => 'Avg Cost / Day (Highest)';

  @override
  String get elecSortChargesDesc => 'Total Charges (Highest)';

  @override
  String elecNotesTooltip(String notes) {
    return 'Bill notes: $notes';
  }

  @override
  String moneySuperLiveSummary(int count, String balance) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
      zero: 'No accounts recorded yet',
    );
    return '$_temp0 • Balance: $balance';
  }

  @override
  String get superTabAccounts => 'Accounts & Nominations';

  @override
  String get superTabStatements => 'Statements';

  @override
  String get superTabCharts => 'Dynamic Charts';

  @override
  String get superAddAccount => 'Add Super Account';

  @override
  String get superEditAccount => 'Edit Super Account';

  @override
  String get superDeleteAccount => 'Delete Super Account';

  @override
  String get superAccountSaved => 'Superannuation account saved.';

  @override
  String get superAccountDeleted => 'Superannuation account deleted.';

  @override
  String get superNoAccounts =>
      'No superannuation accounts recorded yet. Add an account to track balances, investment categories, binding death nominations, and historical statements.';

  @override
  String get superKpiTotalBalance => 'Total Super Balance';

  @override
  String get superKpiActiveAccounts => 'Active Accounts';

  @override
  String get superKpiStatements => 'Statements';

  @override
  String get superKpiNominationAlerts => 'Nomination Alerts';

  @override
  String get superPhaseAccumulation => 'Accumulation';

  @override
  String get superPhaseTtr => 'Transition to Retirement (TTR)';

  @override
  String get superPhasePension => 'Account-Based Pension';

  @override
  String get superFieldFundName => 'Super Fund Name';

  @override
  String get superFieldAccountName => 'Account Name';

  @override
  String get superFieldAccountNumber => 'Member / Account Number (optional)';

  @override
  String get superFieldMember => 'Household Member (optional)';

  @override
  String get superFieldMemberUnassigned => 'Unassigned';

  @override
  String get superFieldPhase => 'Account Phase';

  @override
  String get superFieldTaxFree => 'Tax-Free Component (\$, optional)';

  @override
  String get superFieldTaxable => 'Taxable Component (\$, optional)';

  @override
  String get superFieldActive => 'Active Account';

  @override
  String get superFieldNotes => 'Notes (optional)';

  @override
  String get superStrategyTitle => 'Investment Category';

  @override
  String get superStrategyManage => 'Update Strategy';

  @override
  String get superStrategyHistory => 'Strategy History';

  @override
  String get superStrategyNone => 'No investment category recorded yet.';

  @override
  String get superStrategyEffectiveDate => 'Effective Date (dd/MM/yyyy)';

  @override
  String get superStrategyAddRow => 'Add Option';

  @override
  String get superStrategyCategoryLabel => 'Investment Option';

  @override
  String get superStrategyPctLabel => 'Allocation (%)';

  @override
  String superStrategyTotalLabel(String pct) {
    return 'Total Allocation: $pct%';
  }

  @override
  String get superStrategyValidationTotal =>
      'Investment allocations must sum to exactly 100%.';

  @override
  String get superStrategySaved => 'Investment strategy saved.';

  @override
  String superStrategyEffectiveCaption(String date) {
    return 'Effective $date';
  }

  @override
  String get superNomTitle => 'Death Benefit Nomination';

  @override
  String get superNomManage => 'Manage Nomination';

  @override
  String get superNomTypeLabel => 'Nomination Type';

  @override
  String get superNomTypeBindingLapsing => 'Binding (Lapsing — 3 Years)';

  @override
  String get superNomTypeBindingNonLapsing => 'Binding (Non-Lapsing)';

  @override
  String get superNomTypeNonBinding => 'Non-Binding';

  @override
  String get superNomTypeReversionary => 'Reversionary Pension';

  @override
  String get superNomTypeNone => 'No Nomination';

  @override
  String get superNomEffectiveDate => 'Signed / Effective Date (dd/MM/yyyy)';

  @override
  String get superNomExpiryDate => 'Expiry Date (dd/MM/yyyy)';

  @override
  String get superNomBeneficiariesTitle => 'Nominated Beneficiaries';

  @override
  String get superNomAddBeneficiary => 'Add Beneficiary';

  @override
  String get superNomBeneficiaryName => 'Beneficiary Name';

  @override
  String get superNomRelationship => 'Relationship';

  @override
  String get superNomRelSpouse => 'Spouse / Partner';

  @override
  String get superNomRelChild => 'Child';

  @override
  String get superNomRelFinancial => 'Financial Dependant';

  @override
  String get superNomRelInterdependency => 'Interdependency';

  @override
  String get superNomRelLpr => 'Legal Personal Representative (Estate)';

  @override
  String get superNomTaxDependant => 'Tax Dependant';

  @override
  String get superNomNonTaxDependant => 'Non-Tax Dependant';

  @override
  String get superNomValidationTotal =>
      'Beneficiary allocations must sum to exactly 100%.';

  @override
  String get superNomSaved => 'Death benefit nomination saved.';

  @override
  String get superNomStatusMissing => 'No valid nomination recorded';

  @override
  String superNomStatusExpired(int days) {
    return 'Expired $days days ago — renew immediately';
  }

  @override
  String superNomStatusExpiringSoon(int days, String date) {
    return 'Expires in $days days ($date)';
  }

  @override
  String superNomStatusValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get superNomStatusActive => 'Active nomination';

  @override
  String superLatestBalanceCaption(String date) {
    return 'Latest balance ($date)';
  }

  @override
  String get superNoStatementsYet =>
      'No statements recorded for this account yet. Add a statement or import Superannuation Statement Summary.xlsx.';

  @override
  String get superAddStatement => 'Add Statement';

  @override
  String get superEditStatement => 'Edit Statement';

  @override
  String get superDeleteStatement => 'Delete Statement';

  @override
  String get superStatementSaved => 'Superannuation statement saved.';

  @override
  String get superStatementDeleted => 'Superannuation statement deleted.';

  @override
  String get superImportXlsx => 'Import Summary.xlsx';

  @override
  String get superImportCsv => 'Import CSV';

  @override
  String superImportResult(int imported, int read, int skipped) {
    return 'Imported $imported of $read superannuation statements ($skipped skipped).';
  }

  @override
  String get superSelectAccountLabel => 'Super Account';

  @override
  String get superRollingWindowLabel => 'Rolling Avg';

  @override
  String superRollingYearsOption(int years) {
    return '$years-Period Avg';
  }

  @override
  String get superStatementDateField => 'Statement Date (dd/MM/yyyy)';

  @override
  String get superSectionCoreBalances => 'Balances, Contributions & Costs';

  @override
  String get superSectionContributions =>
      'Optional Contribution Breakdown (\$)';

  @override
  String get superSectionInsurance =>
      'Death, TPD & Income Protection Benefits (\$)';

  @override
  String get superOutflowHelper =>
      'Payments Out, Insurance Premiums, and Fixed Costs are stored as negative outflows; Net Tax and Investment Earnings accept positive or negative values.';

  @override
  String get superFieldSalary => 'Reported Salary (\$)';

  @override
  String get superFieldOpening => 'Opening Balance (\$)';

  @override
  String get superFieldPaymentsIn => 'Total Payments In (\$)';

  @override
  String get superFieldEmployerSg => 'Employer SG (\$)';

  @override
  String get superFieldSalSac => 'Salary Sacrifice (\$)';

  @override
  String get superFieldPersConc => 'Personal Concessional (\$)';

  @override
  String get superFieldPersNonConc => 'Personal Non-Concessional (\$)';

  @override
  String get superFieldDownsizer => 'Downsizer Contribution (\$)';

  @override
  String get superFieldGovCo => 'Gov Co-Contribution (\$)';

  @override
  String get superFieldPaymentsOut => 'Payments Out (-\$)';

  @override
  String get superFieldInsurance => 'Insurance Premiums (-\$)';

  @override
  String get superFieldFixedCosts => 'Fixed Costs / Admin Fees (-\$)';

  @override
  String get superFieldNetTax => 'Net Tax (\$)';

  @override
  String get superFieldEarnings => 'Investment Earnings (\$)';

  @override
  String get superFieldWithdrawal => 'Withdrawal Benefit (\$, optional)';

  @override
  String get superFieldDeathBenefit => 'Death Benefit (\$)';

  @override
  String get superFieldTpdBenefit => 'TPD Benefit (\$)';

  @override
  String get superFieldDeathInsured => 'Death Insured Amount (\$)';

  @override
  String get superFieldTpdInsured => 'TPD Insured Amount (\$)';

  @override
  String get superFieldIncomeProtection => 'Income Protection Payable (\$)';

  @override
  String get superFieldIpNotes =>
      'Income Protection Notes (waiting / benefit period)';

  @override
  String superLiveClosingPreview(
    String closing,
    String beforePct,
    String afterPct,
  ) {
    return 'Computed Closing: $closing • Before Costs: $beforePct • After Costs: $afterPct';
  }

  @override
  String superReconciliationWarning(String variance) {
    return 'Closing Balance differs from Reported Withdrawal Benefit by $variance.';
  }

  @override
  String get superColDate => 'Statement Date';

  @override
  String get superColOpening => 'Opening Bal';

  @override
  String get superColPaymentsIn => 'Payments In';

  @override
  String get superColPaymentsOut => 'Payments Out';

  @override
  String get superColInsurance => 'Insurance';

  @override
  String get superColFixedCosts => 'Fixed Costs';

  @override
  String get superColNetTax => 'Net Tax';

  @override
  String get superColEarnings => 'Earnings';

  @override
  String get superColClosing => 'Closing Bal';

  @override
  String get superColWithdrawal => 'Withdrawal Ben';

  @override
  String get superColBeforeCosts => '% Before Costs';

  @override
  String get superColAfterCosts => '% After Costs';

  @override
  String get superColSalary => 'Salary';

  @override
  String get superColSalaryPct => 'Salary % Inc';

  @override
  String get superColBalPct => 'Bal % Inc';

  @override
  String get superColAvgPct => 'Avg % Inc';

  @override
  String get superColRollingPct => 'Rolling Avg %';

  @override
  String get superColCagr => 'CAGR %';

  @override
  String get superColCumulIn => 'Cumul. In';

  @override
  String get superColCumulEarnings => 'Cumul. Earnings';

  @override
  String get superColDeathBenefit => 'Death Benefit';

  @override
  String get superColTpdBenefit => 'TPD Benefit';

  @override
  String get superColIncomeProtection => 'Income Prot.';

  @override
  String get superExportTitle => 'Superannuation Statement Summary';

  @override
  String superExportSubtitle(String fund, String account) {
    return '$fund — $account';
  }

  @override
  String get superChartTitle => 'Dynamic Superannuation Metric Chart';

  @override
  String get superChartSubtitle =>
      'Select one or more dollar (\$) or percentage (%) metrics to compare over time.';

  @override
  String get superChartNoData =>
      'Add or import at least one statement to view dynamic superannuation charts.';

  @override
  String get superChartDollarMetrics => 'Dollar Metrics (\$)';

  @override
  String get superChartPercentMetrics => 'Return & Growth Metrics (%)';

  @override
  String get superChartRangeAll => 'All';

  @override
  String get superChartRange3y => '3Y';

  @override
  String get superChartRange5y => '5Y';

  @override
  String get superChartRange10y => '10Y';

  @override
  String get superMetricClosingBalance => 'Closing Balance';

  @override
  String get superMetricWithdrawalBenefit => 'Withdrawal Benefit';

  @override
  String get superMetricSalary => 'Salary';

  @override
  String get superMetricPaymentsIn => 'Payments In';

  @override
  String get superMetricPaymentsOut => 'Payments Out';

  @override
  String get superMetricInsurance => 'Insurance Premiums';

  @override
  String get superMetricFixedCosts => 'Fixed Costs';

  @override
  String get superMetricNetTax => 'Net Tax';

  @override
  String get superMetricEarnings => 'Investment Earnings';

  @override
  String get superMetricCumulIn => 'Cumulative Payments In';

  @override
  String get superMetricCumulEarnings => 'Cumulative Earnings';

  @override
  String get superMetricDeathBenefit => 'Death Benefit';

  @override
  String get superMetricTpdBenefit => 'TPD Benefit';

  @override
  String get superMetricIncomeProtection => 'Income Protection';

  @override
  String get superMetricReturnBefore => 'Return % Before Costs';

  @override
  String get superMetricReturnAfter => 'Return % After Costs';

  @override
  String get superMetricBalanceGrowth => 'Balance Growth %';

  @override
  String get superMetricAllTimeAvg => 'All-Time Avg %';

  @override
  String get superMetricRollingAvg => 'Rolling Avg %';

  @override
  String get superMetricCagr => 'CAGR %';

  @override
  String get superMetricSalaryGrowth => 'Salary Growth %';

  @override
  String get superInactiveBadge => 'Inactive';

  @override
  String get superShowInactiveAccounts => 'Show inactive accounts';

  @override
  String superChipTaxFree(String amount) {
    return 'Tax-Free: $amount';
  }

  @override
  String superChipTaxable(String amount) {
    return 'Taxable: $amount';
  }

  @override
  String get superNomExpiryBeforeEffective =>
      'Expiry date must be on or after effective date.';

  @override
  String get superNomSyncThreeYears => 'Set +3 yrs';

  @override
  String get superStrategyDuplicateCategory =>
      'Each investment category can only appear once.';

  @override
  String get superStrategyDeleted => 'Investment strategy deleted.';

  @override
  String superStmtDuplicateDateWarning(String date) {
    return 'A statement dated $date already exists for this account. Saving will add another entry on the same date.';
  }

  @override
  String superStmtApplyBreakdown(String amount) {
    return 'Use breakdown sum ($amount)';
  }

  @override
  String superStmtBreakdownMismatch(String breakdown, String paymentsIn) {
    return 'Breakdown totals $breakdown, which differs from Payments In ($paymentsIn).';
  }

  @override
  String get superStmtSortNewest => 'Newest first';

  @override
  String get superStmtSortOldest => 'Oldest first';

  @override
  String get superStmtAllYears => 'All Years';

  @override
  String get superEmptyImportHint =>
      'Add your first superannuation account to enter statements or import historical rows from Superannuation Statement Summary.xlsx or CSV.';

  @override
  String get dashboardSuperCardTitle => 'Superannuation';

  @override
  String get dashboardSuperEmpty => 'No superannuation accounts recorded yet.';

  @override
  String dashboardSuperAccountsSummary(int accounts, int statements) {
    String _temp0 = intl.Intl.pluralLogic(
      accounts,
      locale: localeName,
      other: '$accounts accounts',
      one: '1 account',
    );
    String _temp1 = intl.Intl.pluralLogic(
      statements,
      locale: localeName,
      other: '$statements statements',
      one: '1 statement',
      zero: '0 statements',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String dashboardSuperNominationAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nomination alerts',
      one: '1 nomination alert',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSuperNominationsOk => 'Nominations up to date';

  @override
  String dashboardSuperLastStatement(String date) {
    return 'Last statement: $date';
  }

  @override
  String get dashboardElectricityCardTitle => 'Electricity Usage & Cost';

  @override
  String dashboardElectricityFyEmpty(String fyLabel) {
    return 'No electricity bills recorded for $fyLabel yet.';
  }

  @override
  String dashboardElectricityFyBillsSummary(int count, String fyLabel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills in $fyLabel',
      one: '1 bill in $fyLabel',
    );
    return '$_temp0';
  }

  @override
  String dashboardElectricityLastBillEnd(String date) {
    return 'Last bill end: $date';
  }

  @override
  String get dashboardOpenElectricity => 'Electricity Tracker';
}

/// The translations for English, as used in Australia (`en_AU`).
class AppLocalizationsEnAu extends AppLocalizationsEn {
  AppLocalizationsEnAu() : super('en_AU');

  @override
  String get appTitle => 'RetireMate';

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
      'Superannuation, Shares, Income & Expenses, Budget, Net Worth, Retrenchment, Age Pension, Cash Flow FIRE Simulator, and Electricity.';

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
  String get moneySubIncExp => 'Income & Expense Tracker';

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
  String get incExpTitle => 'Income & Expense Tracker';

  @override
  String get incExpTabLedger => 'Transactions';

  @override
  String get incExpTabImport => 'Import & Review';

  @override
  String get incExpTabReports => 'Summaries & Tax';

  @override
  String get incExpTabRules => 'Reference & Rules';

  @override
  String get incExpAddTransaction => 'Add Transaction';

  @override
  String get incExpEditTransaction => 'Edit Transaction';

  @override
  String get incExpDeleteTransaction => 'Delete transaction';

  @override
  String incExpBulkMoveButton(int count) {
    return 'Move Selected ($count)';
  }

  @override
  String get incExpBulkMoveTitle => 'Move Selected Transactions to Service';

  @override
  String incExpBulkMoveSuccess(int count, String service) {
    return 'Moved $count transactions to $service.';
  }

  @override
  String get incExpCopyPeriodButton => 'Copy Period';

  @override
  String get incExpCopyPeriodTitle => 'Copy Transactions to Another Month';

  @override
  String get incExpCopySourceMonth => 'Source Month (YYYYMM)';

  @override
  String get incExpCopyTargetYear => 'Target Year';

  @override
  String get incExpCopyTargetMonth => 'Target Month (1-12)';

  @override
  String incExpCopySuccess(int count) {
    return 'Copied $count transactions.';
  }

  @override
  String get incExpFilterSearchHint =>
      'Search supplier, service, account, description...';

  @override
  String get incExpFilterAllMonths => 'All Months';

  @override
  String get incExpFilterAllServices => 'All Services';

  @override
  String get incExpFilterAllAccounts => 'All Accounts';

  @override
  String get incExpFilterClear => 'Clear Filters';

  @override
  String get incExpTagCash => 'Cash';

  @override
  String get incExpTagInvestment => 'Investment';

  @override
  String get incExpTagTax => 'Tax';

  @override
  String get incExpTagDiscretionary => 'Discretionary';

  @override
  String get incExpColDatePaid => 'Date Paid';

  @override
  String get incExpColDateIssued => 'Date Issued';

  @override
  String get incExpColDateApplied => 'Date Applied';

  @override
  String get incExpColYearMonth => 'YYYYMM';

  @override
  String get incExpColTaxYear => 'Tax Year';

  @override
  String get incExpColAccount => 'Account';

  @override
  String get incExpColSupplier => 'Supplier';

  @override
  String get incExpColProvider => 'Provider';

  @override
  String get incExpColService => 'Service';

  @override
  String get incExpColRefNum => 'Ref #';

  @override
  String get incExpColDescription => 'Description';

  @override
  String get incExpColAmount => 'Amount';

  @override
  String get incExpColTags => 'Tags';

  @override
  String get incExpColActions => 'Actions';

  @override
  String get incExpNoTransactions =>
      'No transactions match the current filters. Add a transaction or import a NAB CSV statement or Expenses.xlsx workbook.';

  @override
  String get incExpKpiIncome => 'Total Income';

  @override
  String get incExpKpiExpenses => 'Total Expenses';

  @override
  String get incExpKpiNet => 'Net Cash Flow';

  @override
  String get incExpFieldDatePaid => 'Date Paid (dd/MM/yyyy)';

  @override
  String get incExpFieldDateIssued => 'Date Issued (optional, dd/MM/yyyy)';

  @override
  String get incExpFieldAccount => 'Account';

  @override
  String get incExpFieldSupplier => 'Supplier';

  @override
  String get incExpFieldProvider => 'Provider (optional)';

  @override
  String get incExpFieldService => 'Service';

  @override
  String get incExpFieldRefNum => 'Reference Number (optional)';

  @override
  String get incExpFieldDescription => 'Description (optional)';

  @override
  String get incExpFieldAmount => 'Amount (Income +, Expense -)';

  @override
  String get incExpValidationAmount => 'Enter a valid non-zero amount.';

  @override
  String get incExpTransactionSaved => 'Transaction saved.';

  @override
  String get incExpNoneOption => 'None';

  @override
  String get incExpImportStatementsTitle =>
      'Bank Statement Processing (NAB CSV)';

  @override
  String get incExpImportStatementsSubtitle =>
      'Import NAB CSV files into a staging review queue, refine rules, re-run idempotently, and commit when verified.';

  @override
  String get incExpPeriodStart => 'Period Start (dd/MM/yyyy)';

  @override
  String get incExpPeriodEnd => 'Period End (dd/MM/yyyy)';

  @override
  String get incExpPickNabCsv => 'Import NAB CSV(s)';

  @override
  String get incExpRerunPeriod => 'Re-Run Rules';

  @override
  String get incExpCommitPeriod => 'Commit Period';

  @override
  String get incExpLegacyImportTitle => 'Historical & Legacy Data Imports';

  @override
  String get incExpImportExpensesXlsx => 'Import Expenses.xlsx';

  @override
  String get incExpImportRefDataCsv => 'Import ref_data CSV(s)';

  @override
  String incExpImportCompleted(int imported, int read, int skipped) {
    return 'Imported $imported of $read rows ($skipped skipped).';
  }

  @override
  String incExpAutoSplitNotice(String services) {
    return 'Auto-split services created: $services';
  }

  @override
  String incExpCommitSuccess(int count) {
    return 'Committed $count transactions and finalised period.';
  }

  @override
  String get incExpRerunSuccess =>
      'Re-ran processing rules cleanly on staged batch.';

  @override
  String get incExpReviewFilterAll => 'Staged Final';

  @override
  String get incExpReviewFilterUnmapped => 'Unmapped';

  @override
  String get incExpReviewFilterDropped => 'Dropped';

  @override
  String get incExpStatusUnmapped => 'Unmapped';

  @override
  String get incExpStatusDropped => 'Dropped';

  @override
  String get incExpStatusSplit => 'Split';

  @override
  String get incExpStatusReady => 'Ready';

  @override
  String get incExpNoStagedPeriod =>
      'No bank statement period staged yet. Choose a period and import one or more NAB CSV statements above.';

  @override
  String get incExpPeriodStatusFinalised => 'Finalised';

  @override
  String get incExpPeriodStatusInReview => 'In Review';

  @override
  String get incExpReportMonthSummary => 'Month Summary';

  @override
  String get incExpReportFySummary => 'Financial Year Summary';

  @override
  String get incExpReportAccountSummary => 'Account Summary';

  @override
  String get incExpReportTax => 'Tax Report';

  @override
  String get incExpExportCsv => 'Export CSV';

  @override
  String get incExpExportPdf => 'Export PDF';

  @override
  String get incExpExportExcel => 'Export Excel';

  @override
  String incExpExportSaved(String fileName) {
    return 'Exported $fileName.';
  }

  @override
  String get incExpExportCancelled => 'Report export cancelled.';

  @override
  String get incExpTotalLabel => 'Total';

  @override
  String get incExpTaxYearLabel => 'Australian Financial Year';

  @override
  String get incExpTaxInvestmentSection => 'Investment';

  @override
  String get incExpTaxNonInvestmentSection => 'Non-Investment';

  @override
  String incExpTaxServiceCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count txns',
      one: '1 txn',
    );
    return '$_temp0';
  }

  @override
  String get incExpTaxNoItems =>
      'No tax-tagged transactions recorded for this section in the selected financial year.';

  @override
  String get incExpNoReportData =>
      'No transactions match the current report filters.';

  @override
  String get incExpSectionAccounts => 'Accounts';

  @override
  String get incExpSectionSuppliers => 'Suppliers';

  @override
  String get incExpSectionProviders => 'Providers';

  @override
  String get incExpSectionServices => 'Services (Shared with Budget)';

  @override
  String get incExpSectionDropRules => 'Drop Transaction Rules';

  @override
  String get incExpSectionMappingRules => 'Transaction Mapping Rules';

  @override
  String get incExpSectionSplitRules => 'Transaction Split Rules';

  @override
  String get incExpAddAccount => 'Add Account';

  @override
  String get incExpAddSupplier => 'Add Supplier';

  @override
  String get incExpAddProvider => 'Add Provider';

  @override
  String get incExpAddService => 'Add Service';

  @override
  String get incExpAddDropRule => 'Add Drop Rule';

  @override
  String get incExpAddMappingRule => 'Add Mapping Rule';

  @override
  String get incExpAccountNumber => 'Account Number';

  @override
  String get incExpAccountName => 'Account Name';

  @override
  String get incExpInstitution => 'Institution';

  @override
  String get incExpNameLabel => 'Name';

  @override
  String get incExpTransactionTypePattern => 'Transaction Type Pattern';

  @override
  String get incExpCategoryPattern => 'Category Pattern (optional)';

  @override
  String get incExpMatchModeLabel => 'Match Mode';

  @override
  String get incExpDetailsPattern => 'Transaction Details Pattern';

  @override
  String get incExpMerchantPattern => 'Merchant Name Pattern';

  @override
  String get incExpPriorityLabel => 'Priority (lower runs first)';

  @override
  String get incExpReferenceInUseError =>
      'Cannot delete while referenced by existing transactions or rules.';

  @override
  String get incExpQuickCreateRule => 'Create Rule';

  @override
  String incExpShowingCount(int shown, int total) {
    return 'Showing $shown of $total transactions';
  }

  @override
  String get incExpDetailsTitle => 'Transaction Details';

  @override
  String get incExpViewDetails => 'View details';

  @override
  String get incExpColAccountNumber => 'Account #';

  @override
  String get incExpSelectMonthsTitle => 'Filter by Months (YYYYMM)';

  @override
  String incExpMonthsSelectedCount(int count) {
    return '$count months';
  }

  @override
  String get incExpSelectAll => 'Select All';

  @override
  String get incExpClearSelection => 'Clear';

  @override
  String get incExpApplyFilter => 'Apply';

  @override
  String get incExpMonthStartLabel => 'Month Start';

  @override
  String get incExpMonthEndLabel => 'Month End';

  @override
  String get incExpPresetCurrentFy => 'Current Financial Year';

  @override
  String get incExpPresetCurrentCalendar => 'Current Calendar Year';

  @override
  String get incExpFyFilterLabel => 'Financial Years';

  @override
  String incExpFySelectedCount(int count) {
    return '$count financial years';
  }

  @override
  String get incExpFyLatestSix => 'Latest 6';

  @override
  String get commonDone => 'Done';

  @override
  String get incExpSortButton => 'Sort';

  @override
  String incExpSortButtonCount(int count) {
    return 'Sort ($count)';
  }

  @override
  String get incExpSortDialogTitle => 'Sort Transactions';

  @override
  String get incExpSortAddLevel => 'Add Sort Field';

  @override
  String get incExpSortReset => 'Reset';

  @override
  String get incExpSortAscending => 'Ascending';

  @override
  String get incExpSortDescending => 'Descending';

  @override
  String get incExpSortLevelLabel => 'Sort by';

  @override
  String get incExpSortThenByLabel => 'Then by';

  @override
  String get incExpSortMoveUp => 'Move up';

  @override
  String get incExpSortMoveDown => 'Move down';

  @override
  String get incExpSortRemoveLevel => 'Remove';

  @override
  String get incExpEditAccount => 'Edit Account';

  @override
  String get incExpAccountClosedBadge => 'Closed';

  @override
  String get incExpAccountClosedLabel => 'Account is closed';

  @override
  String get incExpAccountClosedSubtitle =>
      'Exclude from active statement balance checks while retaining historical transactions.';

  @override
  String get incExpMarkAccountClosed => 'Flag account as closed';

  @override
  String get incExpReopenAccount => 'Reopen account';

  @override
  String incExpTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: '0 transactions',
    );
    return '$_temp0';
  }

  @override
  String incExpCannotDeleteWithTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions are',
      one: '1 transaction is',
    );
    return 'Cannot delete while $_temp0 linked.';
  }

  @override
  String get incExpMergeButton => 'Merge';

  @override
  String incExpMergeTitle(String entity) {
    return 'Merge $entity';
  }

  @override
  String get incExpMergeTargetLabel => 'Keep (Merge Into)';

  @override
  String get incExpMergeSourcesLabel =>
      'Select one or more to merge and remove';

  @override
  String get incExpMergeSearchHint => 'Filter list...';

  @override
  String incExpMergePreview(int sources, String target, int transactions) {
    return 'Merge $sources selected into \"$target\" ($transactions transactions will be reassigned).';
  }

  @override
  String incExpMergeSuccess(int sources, String target, int transactions) {
    return 'Merged $sources into \"$target\" ($transactions transactions updated).';
  }

  @override
  String get incExpMergeEmptySources => 'No other items available to merge.';

  @override
  String get incExpAddSplitRule => 'Add Split Rule';

  @override
  String get incExpEditSplitRule => 'Edit Split Rule';

  @override
  String get incExpSplitNeedMappingRule =>
      'Create at least one Transaction Mapping Rule before adding a split rule.';

  @override
  String get incExpSplitParentRule => 'Parent Mapping Rule';

  @override
  String get incExpSplitMatchAmount => 'Match Amount (Income +, Expense -)';

  @override
  String get incExpSplitTolerance => 'Tolerance (AUD)';

  @override
  String get incExpSplitActiveLabel => 'Rule is active';

  @override
  String get incExpSplitInactiveBadge => 'Inactive';

  @override
  String get incExpSplitLinesHeading => 'Split Lines';

  @override
  String get incExpSplitAddLine => 'Add Split Line';

  @override
  String incExpSplitLineLabel(int index) {
    return 'Line $index';
  }

  @override
  String get incExpSplitUseRuleDefault => 'Use mapping rule default';

  @override
  String get incExpSplitLineAmount => 'Split Amount (Income +, Expense -)';

  @override
  String get incExpSplitLineDescription => 'Description Override (optional)';

  @override
  String get incExpSplitLineSupplier => 'Supplier Override (optional)';

  @override
  String incExpSplitLinesSum(String total) {
    return 'Lines total: $total';
  }

  @override
  String get incExpValidationNonNegative => 'Enter a valid number (>= 0).';

  @override
  String get incExpValidationNumber => 'Enter a valid number.';

  @override
  String get incExpEditMappingRule => 'Edit Mapping Rule';

  @override
  String get incExpAccountNumberPattern => 'Account Number Pattern (optional)';

  @override
  String get incExpFieldAccountOptional => 'Account (optional)';

  @override
  String get incExpStep1Title => 'Step 1 — Select Period & NAB CSV File(s)';

  @override
  String get incExpStep1Hint =>
      'You can select one or more NAB CSV statement files at once (for example, bank and credit card accounts). Only transactions within the start and end dates are staged for review — nothing is added to your Transactions ledger until you commit in Step 3.';

  @override
  String get incExpStep2Title =>
      'Step 2 — Review Staged Transactions & Refine Rules';

  @override
  String get incExpStep2Hint =>
      'Check unmapped or dropped rows below. Click Create Rule on any unmapped row to map it and automatically re-run rules, or click Re-Run Rules after editing rules in Reference & Rules.';

  @override
  String get incExpStep3Title => 'Step 3 — Commit to Transactions Ledger';

  @override
  String incExpStep3ReadyHint(int count, int dropped) {
    return 'Ready to commit $count staged transactions ($dropped dropped excluded) to your Transactions ledger.';
  }

  @override
  String incExpStep3UnmappedWarning(int unmapped) {
    String _temp0 = intl.Intl.pluralLogic(
      unmapped,
      locale: localeName,
      other: '$unmapped transactions are',
      one: '1 transaction is',
    );
    return '$_temp0 still unmapped and will be assigned to Unknown if committed now.';
  }

  @override
  String get incExpStep3FinalisedHint =>
      'This period is finalised — its transactions have already been committed to your Transactions ledger.';

  @override
  String get incExpStagedPeriodsLabel => 'Staged Periods';

  @override
  String get incExpFilterDescAll =>
      'Showing all non-dropped transactions that will be added to your Transactions ledger when committed.';

  @override
  String get incExpFilterDescUnmapped =>
      'Showing transactions with no matching mapping rule. Click Create Rule on a row to map it and re-run.';

  @override
  String get incExpFilterDescDropped =>
      'Showing internal transfers or notices matched by a Drop Rule — excluded when committing.';

  @override
  String incExpNabFilesLoaded(int fileCount, String fileNames, String summary) {
    String _temp0 = intl.Intl.pluralLogic(
      fileCount,
      locale: localeName,
      other: '$fileCount CSV files',
      one: '1 CSV file',
    );
    return 'Loaded $_temp0 ($fileNames): $summary';
  }

  @override
  String get incExpLegacyImportSubtitle =>
      'One-off migration tools for existing spreadsheets and rule CSVs. Unlike NAB CSV statements, these import directly without staging.';

  @override
  String get incExpLegacyExpensesHint =>
      'Select a single Expenses.xlsx workbook (Transactions worksheet). Legacy signs are converted automatically (Income +, Expenses -), blank references map to Unknown, and rows are imported directly into your Transactions ledger.';

  @override
  String get incExpLegacyRefDataHint =>
      'Select one or more ref_data CSV files at once (account_mapping.csv, date_processed.csv, drop_transaction_mapping.csv, transaction_mapping.csv, transaction_split_mapping.csv). Files are matched automatically by filename and loaded into Reference & Rules.';

  @override
  String incExpRefDataRecognised(String files) {
    return 'Matched files: $files';
  }

  @override
  String incExpRefDataUnrecognised(String files) {
    return 'Skipped unrecognised CSV(s): $files';
  }

  @override
  String get incExpNoRowsInFilter =>
      'No staged transactions match this filter.';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClearSearch => 'Clear search';

  @override
  String get incExpShowFilters => 'Show filters';

  @override
  String get incExpHideFilters => 'Hide filters';

  @override
  String get timeDecreaseAge => 'Decrease age';

  @override
  String get timeIncreaseAge => 'Increase age';

  @override
  String get commonPickDateTooltip => 'Select date';

  @override
  String get commonConfirmDeleteTitle => 'Confirm Delete';

  @override
  String commonConfirmDeleteMessage(String item) {
    return 'Delete \"$item\"? This action cannot be undone.';
  }

  @override
  String get commonDuplicateEntryError =>
      'An entry with this value already exists.';

  @override
  String incExpFyLabel(int year) {
    return '30 June $year';
  }

  @override
  String get incExpEditDropRule => 'Edit Drop Rule';

  @override
  String incExpRulePriorityBadge(int priority) {
    return 'P$priority';
  }

  @override
  String incExpRuleAccountPrefix(String value) {
    return 'Account: $value';
  }

  @override
  String incExpRuleAccountNumPrefix(String value) {
    return 'Account #: $value';
  }

  @override
  String incExpRuleDetailsPrefix(String value) {
    return 'Details: $value';
  }

  @override
  String incExpRuleMerchantPrefix(String value) {
    return 'Merchant: $value';
  }

  @override
  String incExpRuleProviderPrefix(String value) {
    return 'Provider: $value';
  }

  @override
  String incExpSplitRuleFallbackLabel(int id) {
    return 'Rule #$id';
  }

  @override
  String get incExpTaxExportSection => 'Section';

  @override
  String incExpTaxExportSubtotal(String section) {
    return '$section Subtotal';
  }

  @override
  String get incExpTaxExportGrandTotal => 'Grand Total';

  @override
  String incExpTaxExportSubtitle(String fyLabel) {
    return 'Australian Financial Year ending $fyLabel';
  }

  @override
  String incExpTaxFilteredTotal(String filtered, String total) {
    return 'Filtered: $filtered of $total';
  }

  @override
  String get incExpDiscardPeriodButton => 'Discard Period';

  @override
  String get incExpDiscardPeriodConfirm =>
      'Discard this uncommitted staged period and its raw rows? Committed transactions are not affected.';

  @override
  String get incExpDiscardPeriodSuccess => 'Discarded staged period.';

  @override
  String get incExpCommitConfirmTitle => 'Commit Staged Period';

  @override
  String incExpCommitConfirmMessage(int count, int dropped) {
    return 'Commit $count transactions to your Transactions ledger and finalise this period? ($dropped dropped excluded).';
  }

  @override
  String incExpCommitConfirmUnmapped(int unmapped) {
    return 'Warning: $unmapped unmapped transactions will be assigned to Unknown.';
  }

  @override
  String get incExpEditStagedTitle => 'Edit Staged Transaction';

  @override
  String get incExpEomBalancesHeading => 'End-of-Month Account Balances';

  @override
  String get incExpRefSearchHint => 'Filter by name or pattern...';

  @override
  String get incExpRefSortName => 'Name (A–Z)';

  @override
  String get incExpRefSortMostTxns => 'Most Transactions';

  @override
  String get incExpRefSortUnused => 'Unused First';

  @override
  String get incExpShowClosedAccounts => 'Show closed accounts';

  @override
  String get dashboardCashFlowCardTitle => 'Current FY Cash Flow';

  @override
  String dashboardCashFlowEmpty(String fyLabel) {
    return 'No transactions recorded for $fyLabel yet.';
  }

  @override
  String dashboardCashFlowTxnCount(int count, String fyLabel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: '0 transactions',
    );
    return '$_temp0 in $fyLabel';
  }

  @override
  String dashboardSchedulesEffective(int year) {
    return 'Statutory rates effective through $year';
  }

  @override
  String get moneyActiveModulesTitle => 'Available Modules';

  @override
  String get moneyUpcomingModulesTitle => 'Upcoming Modules';

  @override
  String moneyIncExpLiveSummary(int count, String net) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: 'No transactions yet',
    );
    return '$_temp0 • Current FY Net: $net';
  }

  @override
  String get timeActuarialScalingNote =>
      'Actuarial mortality scaling differs slightly from a straight factor sum.';

  @override
  String glossaryResultCount(int shown, int total) {
    return 'Showing $shown of $total topics';
  }

  @override
  String settingsLastBackupLabel(String date) {
    return 'Last backup exported: $date';
  }

  @override
  String get settingsNoBackupYet => 'No JSON backup exported yet.';

  @override
  String settingsLocalDataSummary(
    int transactions,
    int snapshots,
    int bills,
    int superAccounts,
    int superStatements,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      transactions,
      locale: localeName,
      other: '$transactions transactions',
      one: '1 transaction',
    );
    String _temp1 = intl.Intl.pluralLogic(
      snapshots,
      locale: localeName,
      other: '$snapshots longevity snapshots',
      one: '1 longevity snapshot',
    );
    String _temp2 = intl.Intl.pluralLogic(
      bills,
      locale: localeName,
      other: '$bills electricity bills',
      one: '1 electricity bill',
    );
    String _temp3 = intl.Intl.pluralLogic(
      superAccounts,
      locale: localeName,
      other: '$superAccounts super accounts',
      one: '1 super account',
    );
    String _temp4 = intl.Intl.pluralLogic(
      superStatements,
      locale: localeName,
      other: '$superStatements super statements',
      one: '1 super statement',
    );
    return '$_temp0 • $_temp1 • $_temp2 • $_temp3 • $_temp4';
  }

  @override
  String moneyElecLiveSummary(int count, String net) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
      zero: 'No bills recorded yet',
    );
    return '$_temp0 • Net Cost: $net';
  }

  @override
  String get elecTabBills => 'Bills';

  @override
  String get elecTabSummary => 'FY Summary';

  @override
  String get elecTabCharts => 'Trends & Charts';

  @override
  String get elecAddBill => 'Add Bill';

  @override
  String get elecEditBill => 'Edit Bill';

  @override
  String get elecDeleteBill => 'Delete Bill';

  @override
  String get elecBillSaved => 'Electricity bill saved.';

  @override
  String get elecBillDeleted => 'Electricity bill deleted.';

  @override
  String get elecImportXlsx => 'Import Expenses.xlsx';

  @override
  String get elecImportCsv => 'Import CSV';

  @override
  String elecImportResult(int imported, int read, int skipped) {
    return 'Imported $imported of $read electricity bills ($skipped skipped).';
  }

  @override
  String get elecNoBills =>
      'No electricity bills recorded yet. Add a bill or import the Electricity worksheet from Expenses.xlsx.';

  @override
  String get elecNoSummaryData =>
      'Add or import electricity bills to view the Australian Financial Year summary.';

  @override
  String get elecNoChartData =>
      'Add or import electricity bills to view seasonal daily cost and solar offset trends.';

  @override
  String get elecKpiBills => 'Bills';

  @override
  String get elecKpiTotalDays => 'Total Days';

  @override
  String get elecKpiTotalCharges => 'Total Charges';

  @override
  String get elecKpiSolarExport => 'Solar Export';

  @override
  String get elecKpiNetPaid => 'Total Paid (Net)';

  @override
  String get elecKpiAvgPerDay => 'Avg Cost / Day';

  @override
  String get elecFilterAllYears => 'All Financial Years';

  @override
  String get elecFieldStartDate => 'Start Date (dd/MM/yyyy)';

  @override
  String get elecFieldEndDate => 'End Date (dd/MM/yyyy)';

  @override
  String get elecFieldRetailer => 'Retailer (optional)';

  @override
  String get elecFieldPlanName => 'Plan Name (optional)';

  @override
  String get elecFieldPeak => 'Peak Charge (\$)';

  @override
  String get elecFieldOffPeak => 'Off-Peak Charge (\$)';

  @override
  String get elecFieldShoulder => 'Shoulder Charge (\$, optional)';

  @override
  String get elecFieldDailySupply => 'Daily Supply Charge (\$)';

  @override
  String get elecFieldSolarExport => 'Solar Export Credit (-\$)';

  @override
  String get elecFieldBillRelief => 'Government Bill Relief (-\$)';

  @override
  String get elecFieldCreditNonBillable => 'Credit Non-Billable Period (-\$)';

  @override
  String get elecFieldReversedCharge => 'Reversed Charge (-\$)';

  @override
  String get elecFieldPeakKwh => 'Peak Usage (kWh, optional)';

  @override
  String get elecFieldOffPeakKwh => 'Off-Peak Usage (kWh, optional)';

  @override
  String get elecFieldShoulderKwh => 'Shoulder Usage (kWh, optional)';

  @override
  String get elecFieldSolarKwh => 'Solar Export (kWh, optional)';

  @override
  String get elecFieldNotes => 'Notes (optional)';

  @override
  String get elecSectionDatesMeta => 'Billing Period & Plan';

  @override
  String get elecSectionCharges => 'Charges (positive \$)';

  @override
  String get elecSectionCredits =>
      'Solar & Credits (entered as negative or positive credit)';

  @override
  String get elecSectionUsageKwh => 'Optional Usage (kWh)';

  @override
  String get elecValidationEndBeforeStart =>
      'End date must be on or after start date.';

  @override
  String get elecValidationInvalidNumber => 'Enter a valid number.';

  @override
  String get elecSplitPreviewTitle => 'Cross-30 June Pro-Rata Split Preview';

  @override
  String elecSplitPreviewSubtitle(int days, int count) {
    return 'This $days-day bill spans multiple Australian Financial Years and will automatically split into $count linked segments reconciling to \$0.00 variance.';
  }

  @override
  String elecSplitSegmentSummary(
    String fyLabel,
    String start,
    String end,
    int days,
    String charges,
    String net,
  ) {
    return '$fyLabel: $start – $end ($days days) • Charges $charges • Net $net';
  }

  @override
  String elecSplitBadge(int count) {
    return 'Split across $count FYs';
  }

  @override
  String elecLiveTotalsSummary(
    int days,
    String charges,
    String afterSolar,
    String net,
    String perDay,
  ) {
    return '$days days • Charges $charges • After Solar $afterSolar • Net $net ($perDay/day)';
  }

  @override
  String get elecColStartDate => 'Start Date';

  @override
  String get elecColEndDate => 'End Date';

  @override
  String get elecColPlan => 'Retailer / Plan';

  @override
  String get elecColUsage => 'Usage (kWh)';

  @override
  String get elecColTaxYear => 'Tax Year';

  @override
  String get elecColDays => 'Total Days';

  @override
  String get elecColPeak => 'Peak';

  @override
  String get elecColOffPeak => 'Off-Peak';

  @override
  String get elecColShoulder => 'Shoulder';

  @override
  String get elecColDailySupply => 'Daily Supply';

  @override
  String get elecColTotalCharges => 'Total Charges';

  @override
  String get elecColSolarExport => 'Solar Export';

  @override
  String get elecColAfterSolar => 'After Solar';

  @override
  String get elecColBillRelief => 'Bill Relief';

  @override
  String get elecColCreditNonBillable => 'Non-Billable Credit';

  @override
  String get elecColReversedCharge => 'Reversed Charge';

  @override
  String get elecColTotalPaid => 'Total Paid';

  @override
  String get elecColAvgCostPerDay => 'Avg Cost/Day';

  @override
  String get elecColAvgChargePerDay => 'Avg Charge/Day';

  @override
  String get elecColAvgAfterSolarPerDay => 'Avg After Solar/Day';

  @override
  String get elecColAvgSolarPerDay => 'Avg Solar/Day';

  @override
  String get elecSummaryTitle =>
      'Electricity Summary by Australian Financial Year';

  @override
  String get elecSummaryTotalResult => 'Total Result';

  @override
  String get elecExportSubtitle =>
      'Grouped by Australian Financial Year (1 July – 30 June)';

  @override
  String get elecChartDailyTitle =>
      'Seasonal Daily Charges, Solar Offset & Net Cost (\$/day)';

  @override
  String get elecChartDailySubtitle =>
      'Compare daily grid charges, solar export credits, and net daily cost across billing periods.';

  @override
  String get elecChartFyTitle =>
      'Annual Electricity Cost Breakdown by Financial Year (\$)';

  @override
  String get elecChartFySubtitle =>
      'Total grid charges vs solar export offset and net amount paid per Australian Financial Year.';

  @override
  String get elecLegendChargesDay => 'Charges / day';

  @override
  String get elecLegendAfterSolarDay => 'After Solar / day';

  @override
  String get elecLegendNetDay => 'Net Cost / day';

  @override
  String get elecLegendSolarDay => 'Solar Export / day';

  @override
  String get elecLegendTotalCharges => 'Total Charges';

  @override
  String get elecLegendSolarOffset => 'Solar Offset';

  @override
  String get elecLegendNetPaid => 'Net Paid';

  @override
  String elecUsageBadge(String usage, String solar) {
    return '$usage kWh used • $solar kWh exported';
  }

  @override
  String dashboardRatesStaleHint(int year) {
    return 'Bundled rates may need updating for $year.';
  }

  @override
  String get timeBmiApplied => 'BMI Applied';

  @override
  String get incExpRefSectionServicesChip => 'Services';

  @override
  String get incExpFilterSearchHintShort => 'Search...';

  @override
  String get elecValidationNonNegative => 'Enter 0 or a positive number.';

  @override
  String get elecCreditsHelper =>
      'Credits may be entered as positive or negative values; RetireMate stores them as negative offsets.';

  @override
  String get elecOverlapWarningTitle => 'Overlapping billing period detected';

  @override
  String elecOverlapWarningBody(String start, String end) {
    return 'Overlaps existing bill $start – $end. Saving will include both periods in FY totals.';
  }

  @override
  String elecFyShortLabel(int year) {
    return 'FY $year';
  }

  @override
  String elecChartTooltipPerDay(String series, String amount) {
    return '$series: $amount/day';
  }

  @override
  String get elecSearchHint => 'Search retailer, plan, or notes...';

  @override
  String get elecSortLabel => 'Sort by';

  @override
  String get elecSortDateDesc => 'Date (Newest first)';

  @override
  String get elecSortDateAsc => 'Date (Oldest first)';

  @override
  String get elecSortPaidDesc => 'Total Paid (Highest)';

  @override
  String get elecSortPaidAsc => 'Total Paid (Lowest)';

  @override
  String get elecSortAvgDayDesc => 'Avg Cost / Day (Highest)';

  @override
  String get elecSortChargesDesc => 'Total Charges (Highest)';

  @override
  String elecNotesTooltip(String notes) {
    return 'Bill notes: $notes';
  }

  @override
  String moneySuperLiveSummary(int count, String balance) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
      zero: 'No accounts recorded yet',
    );
    return '$_temp0 • Balance: $balance';
  }

  @override
  String get superTabAccounts => 'Accounts & Nominations';

  @override
  String get superTabStatements => 'Statements';

  @override
  String get superTabCharts => 'Dynamic Charts';

  @override
  String get superAddAccount => 'Add Super Account';

  @override
  String get superEditAccount => 'Edit Super Account';

  @override
  String get superDeleteAccount => 'Delete Super Account';

  @override
  String get superAccountSaved => 'Superannuation account saved.';

  @override
  String get superAccountDeleted => 'Superannuation account deleted.';

  @override
  String get superNoAccounts =>
      'No superannuation accounts recorded yet. Add an account to track balances, investment categories, binding death nominations, and historical statements.';

  @override
  String get superKpiTotalBalance => 'Total Super Balance';

  @override
  String get superKpiActiveAccounts => 'Active Accounts';

  @override
  String get superKpiStatements => 'Statements';

  @override
  String get superKpiNominationAlerts => 'Nomination Alerts';

  @override
  String get superPhaseAccumulation => 'Accumulation';

  @override
  String get superPhaseTtr => 'Transition to Retirement (TTR)';

  @override
  String get superPhasePension => 'Account-Based Pension';

  @override
  String get superFieldFundName => 'Super Fund Name';

  @override
  String get superFieldAccountName => 'Account Name';

  @override
  String get superFieldAccountNumber => 'Member / Account Number (optional)';

  @override
  String get superFieldMember => 'Household Member (optional)';

  @override
  String get superFieldMemberUnassigned => 'Unassigned';

  @override
  String get superFieldPhase => 'Account Phase';

  @override
  String get superFieldTaxFree => 'Tax-Free Component (\$, optional)';

  @override
  String get superFieldTaxable => 'Taxable Component (\$, optional)';

  @override
  String get superFieldActive => 'Active Account';

  @override
  String get superFieldNotes => 'Notes (optional)';

  @override
  String get superStrategyTitle => 'Investment Category';

  @override
  String get superStrategyManage => 'Update Strategy';

  @override
  String get superStrategyHistory => 'Strategy History';

  @override
  String get superStrategyNone => 'No investment category recorded yet.';

  @override
  String get superStrategyEffectiveDate => 'Effective Date (dd/MM/yyyy)';

  @override
  String get superStrategyAddRow => 'Add Option';

  @override
  String get superStrategyCategoryLabel => 'Investment Option';

  @override
  String get superStrategyPctLabel => 'Allocation (%)';

  @override
  String superStrategyTotalLabel(String pct) {
    return 'Total Allocation: $pct%';
  }

  @override
  String get superStrategyValidationTotal =>
      'Investment allocations must sum to exactly 100%.';

  @override
  String get superStrategySaved => 'Investment strategy saved.';

  @override
  String superStrategyEffectiveCaption(String date) {
    return 'Effective $date';
  }

  @override
  String get superNomTitle => 'Death Benefit Nomination';

  @override
  String get superNomManage => 'Manage Nomination';

  @override
  String get superNomTypeLabel => 'Nomination Type';

  @override
  String get superNomTypeBindingLapsing => 'Binding (Lapsing — 3 Years)';

  @override
  String get superNomTypeBindingNonLapsing => 'Binding (Non-Lapsing)';

  @override
  String get superNomTypeNonBinding => 'Non-Binding';

  @override
  String get superNomTypeReversionary => 'Reversionary Pension';

  @override
  String get superNomTypeNone => 'No Nomination';

  @override
  String get superNomEffectiveDate => 'Signed / Effective Date (dd/MM/yyyy)';

  @override
  String get superNomExpiryDate => 'Expiry Date (dd/MM/yyyy)';

  @override
  String get superNomBeneficiariesTitle => 'Nominated Beneficiaries';

  @override
  String get superNomAddBeneficiary => 'Add Beneficiary';

  @override
  String get superNomBeneficiaryName => 'Beneficiary Name';

  @override
  String get superNomRelationship => 'Relationship';

  @override
  String get superNomRelSpouse => 'Spouse / Partner';

  @override
  String get superNomRelChild => 'Child';

  @override
  String get superNomRelFinancial => 'Financial Dependant';

  @override
  String get superNomRelInterdependency => 'Interdependency';

  @override
  String get superNomRelLpr => 'Legal Personal Representative (Estate)';

  @override
  String get superNomTaxDependant => 'Tax Dependant';

  @override
  String get superNomNonTaxDependant => 'Non-Tax Dependant';

  @override
  String get superNomValidationTotal =>
      'Beneficiary allocations must sum to exactly 100%.';

  @override
  String get superNomSaved => 'Death benefit nomination saved.';

  @override
  String get superNomStatusMissing => 'No valid nomination recorded';

  @override
  String superNomStatusExpired(int days) {
    return 'Expired $days days ago — renew immediately';
  }

  @override
  String superNomStatusExpiringSoon(int days, String date) {
    return 'Expires in $days days ($date)';
  }

  @override
  String superNomStatusValidUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get superNomStatusActive => 'Active nomination';

  @override
  String superLatestBalanceCaption(String date) {
    return 'Latest balance ($date)';
  }

  @override
  String get superNoStatementsYet =>
      'No statements recorded for this account yet. Add a statement or import Superannuation Statement Summary.xlsx.';

  @override
  String get superAddStatement => 'Add Statement';

  @override
  String get superEditStatement => 'Edit Statement';

  @override
  String get superDeleteStatement => 'Delete Statement';

  @override
  String get superStatementSaved => 'Superannuation statement saved.';

  @override
  String get superStatementDeleted => 'Superannuation statement deleted.';

  @override
  String get superImportXlsx => 'Import Summary.xlsx';

  @override
  String get superImportCsv => 'Import CSV';

  @override
  String superImportResult(int imported, int read, int skipped) {
    return 'Imported $imported of $read superannuation statements ($skipped skipped).';
  }

  @override
  String get superSelectAccountLabel => 'Super Account';

  @override
  String get superRollingWindowLabel => 'Rolling Avg';

  @override
  String superRollingYearsOption(int years) {
    return '$years-Period Avg';
  }

  @override
  String get superStatementDateField => 'Statement Date (dd/MM/yyyy)';

  @override
  String get superSectionCoreBalances => 'Balances, Contributions & Costs';

  @override
  String get superSectionContributions =>
      'Optional Contribution Breakdown (\$)';

  @override
  String get superSectionInsurance =>
      'Death, TPD & Income Protection Benefits (\$)';

  @override
  String get superOutflowHelper =>
      'Payments Out, Insurance Premiums, and Fixed Costs are stored as negative outflows; Net Tax and Investment Earnings accept positive or negative values.';

  @override
  String get superFieldSalary => 'Reported Salary (\$)';

  @override
  String get superFieldOpening => 'Opening Balance (\$)';

  @override
  String get superFieldPaymentsIn => 'Total Payments In (\$)';

  @override
  String get superFieldEmployerSg => 'Employer SG (\$)';

  @override
  String get superFieldSalSac => 'Salary Sacrifice (\$)';

  @override
  String get superFieldPersConc => 'Personal Concessional (\$)';

  @override
  String get superFieldPersNonConc => 'Personal Non-Concessional (\$)';

  @override
  String get superFieldDownsizer => 'Downsizer Contribution (\$)';

  @override
  String get superFieldGovCo => 'Gov Co-Contribution (\$)';

  @override
  String get superFieldPaymentsOut => 'Payments Out (-\$)';

  @override
  String get superFieldInsurance => 'Insurance Premiums (-\$)';

  @override
  String get superFieldFixedCosts => 'Fixed Costs / Admin Fees (-\$)';

  @override
  String get superFieldNetTax => 'Net Tax (\$)';

  @override
  String get superFieldEarnings => 'Investment Earnings (\$)';

  @override
  String get superFieldWithdrawal => 'Withdrawal Benefit (\$, optional)';

  @override
  String get superFieldDeathBenefit => 'Death Benefit (\$)';

  @override
  String get superFieldTpdBenefit => 'TPD Benefit (\$)';

  @override
  String get superFieldDeathInsured => 'Death Insured Amount (\$)';

  @override
  String get superFieldTpdInsured => 'TPD Insured Amount (\$)';

  @override
  String get superFieldIncomeProtection => 'Income Protection Payable (\$)';

  @override
  String get superFieldIpNotes =>
      'Income Protection Notes (waiting / benefit period)';

  @override
  String superLiveClosingPreview(
    String closing,
    String beforePct,
    String afterPct,
  ) {
    return 'Computed Closing: $closing • Before Costs: $beforePct • After Costs: $afterPct';
  }

  @override
  String superReconciliationWarning(String variance) {
    return 'Closing Balance differs from Reported Withdrawal Benefit by $variance.';
  }

  @override
  String get superColDate => 'Statement Date';

  @override
  String get superColOpening => 'Opening Bal';

  @override
  String get superColPaymentsIn => 'Payments In';

  @override
  String get superColPaymentsOut => 'Payments Out';

  @override
  String get superColInsurance => 'Insurance';

  @override
  String get superColFixedCosts => 'Fixed Costs';

  @override
  String get superColNetTax => 'Net Tax';

  @override
  String get superColEarnings => 'Earnings';

  @override
  String get superColClosing => 'Closing Bal';

  @override
  String get superColWithdrawal => 'Withdrawal Ben';

  @override
  String get superColBeforeCosts => '% Before Costs';

  @override
  String get superColAfterCosts => '% After Costs';

  @override
  String get superColSalary => 'Salary';

  @override
  String get superColSalaryPct => 'Salary % Inc';

  @override
  String get superColBalPct => 'Bal % Inc';

  @override
  String get superColAvgPct => 'Avg % Inc';

  @override
  String get superColRollingPct => 'Rolling Avg %';

  @override
  String get superColCagr => 'CAGR %';

  @override
  String get superColCumulIn => 'Cumul. In';

  @override
  String get superColCumulEarnings => 'Cumul. Earnings';

  @override
  String get superColDeathBenefit => 'Death Benefit';

  @override
  String get superColTpdBenefit => 'TPD Benefit';

  @override
  String get superColIncomeProtection => 'Income Prot.';

  @override
  String get superExportTitle => 'Superannuation Statement Summary';

  @override
  String superExportSubtitle(String fund, String account) {
    return '$fund — $account';
  }

  @override
  String get superChartTitle => 'Dynamic Superannuation Metric Chart';

  @override
  String get superChartSubtitle =>
      'Select one or more dollar (\$) or percentage (%) metrics to compare over time.';

  @override
  String get superChartNoData =>
      'Add or import at least one statement to view dynamic superannuation charts.';

  @override
  String get superChartDollarMetrics => 'Dollar Metrics (\$)';

  @override
  String get superChartPercentMetrics => 'Return & Growth Metrics (%)';

  @override
  String get superChartRangeAll => 'All';

  @override
  String get superChartRange3y => '3Y';

  @override
  String get superChartRange5y => '5Y';

  @override
  String get superChartRange10y => '10Y';

  @override
  String get superMetricClosingBalance => 'Closing Balance';

  @override
  String get superMetricWithdrawalBenefit => 'Withdrawal Benefit';

  @override
  String get superMetricSalary => 'Salary';

  @override
  String get superMetricPaymentsIn => 'Payments In';

  @override
  String get superMetricPaymentsOut => 'Payments Out';

  @override
  String get superMetricInsurance => 'Insurance Premiums';

  @override
  String get superMetricFixedCosts => 'Fixed Costs';

  @override
  String get superMetricNetTax => 'Net Tax';

  @override
  String get superMetricEarnings => 'Investment Earnings';

  @override
  String get superMetricCumulIn => 'Cumulative Payments In';

  @override
  String get superMetricCumulEarnings => 'Cumulative Earnings';

  @override
  String get superMetricDeathBenefit => 'Death Benefit';

  @override
  String get superMetricTpdBenefit => 'TPD Benefit';

  @override
  String get superMetricIncomeProtection => 'Income Protection';

  @override
  String get superMetricReturnBefore => 'Return % Before Costs';

  @override
  String get superMetricReturnAfter => 'Return % After Costs';

  @override
  String get superMetricBalanceGrowth => 'Balance Growth %';

  @override
  String get superMetricAllTimeAvg => 'All-Time Avg %';

  @override
  String get superMetricRollingAvg => 'Rolling Avg %';

  @override
  String get superMetricCagr => 'CAGR %';

  @override
  String get superMetricSalaryGrowth => 'Salary Growth %';

  @override
  String get superInactiveBadge => 'Inactive';

  @override
  String get superShowInactiveAccounts => 'Show inactive accounts';

  @override
  String superChipTaxFree(String amount) {
    return 'Tax-Free: $amount';
  }

  @override
  String superChipTaxable(String amount) {
    return 'Taxable: $amount';
  }

  @override
  String get superNomExpiryBeforeEffective =>
      'Expiry date must be on or after effective date.';

  @override
  String get superNomSyncThreeYears => 'Set +3 yrs';

  @override
  String get superStrategyDuplicateCategory =>
      'Each investment category can only appear once.';

  @override
  String get superStrategyDeleted => 'Investment strategy deleted.';

  @override
  String superStmtDuplicateDateWarning(String date) {
    return 'A statement dated $date already exists for this account. Saving will add another entry on the same date.';
  }

  @override
  String superStmtApplyBreakdown(String amount) {
    return 'Use breakdown sum ($amount)';
  }

  @override
  String superStmtBreakdownMismatch(String breakdown, String paymentsIn) {
    return 'Breakdown totals $breakdown, which differs from Payments In ($paymentsIn).';
  }

  @override
  String get superStmtSortNewest => 'Newest first';

  @override
  String get superStmtSortOldest => 'Oldest first';

  @override
  String get superStmtAllYears => 'All Years';

  @override
  String get superEmptyImportHint =>
      'Add your first superannuation account to enter statements or import historical rows from Superannuation Statement Summary.xlsx or CSV.';

  @override
  String get dashboardSuperCardTitle => 'Superannuation';

  @override
  String get dashboardSuperEmpty => 'No superannuation accounts recorded yet.';

  @override
  String dashboardSuperAccountsSummary(int accounts, int statements) {
    String _temp0 = intl.Intl.pluralLogic(
      accounts,
      locale: localeName,
      other: '$accounts accounts',
      one: '1 account',
    );
    String _temp1 = intl.Intl.pluralLogic(
      statements,
      locale: localeName,
      other: '$statements statements',
      one: '1 statement',
      zero: '0 statements',
    );
    return '$_temp0 • $_temp1';
  }

  @override
  String dashboardSuperNominationAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nomination alerts',
      one: '1 nomination alert',
    );
    return '$_temp0';
  }

  @override
  String get dashboardSuperNominationsOk => 'Nominations up to date';

  @override
  String dashboardSuperLastStatement(String date) {
    return 'Last statement: $date';
  }

  @override
  String get dashboardElectricityCardTitle => 'Electricity Usage & Cost';

  @override
  String dashboardElectricityFyEmpty(String fyLabel) {
    return 'No electricity bills recorded for $fyLabel yet.';
  }

  @override
  String dashboardElectricityFyBillsSummary(int count, String fyLabel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills in $fyLabel',
      one: '1 bill in $fyLabel',
    );
    return '$_temp0';
  }

  @override
  String dashboardElectricityLastBillEnd(String date) {
    return 'Last bill end: $date';
  }

  @override
  String get dashboardOpenElectricity => 'Electricity Tracker';
}
