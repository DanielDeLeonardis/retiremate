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
      'Informational tool only â€” RetireMate does not provide licensed financial, tax, legal, or medical advice.';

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
  String get dashboardPhase2Title => 'Phase 2 Modules (Holistic â€” Upcoming)';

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
  String get moduleTimeTitle => 'Time Module';

  @override
  String get moduleTimeDescription =>
      'ABS life expectancy percentile tables and personalised longevity calculator (Sub-Phase 1.2).';

  @override
  String get moduleMoneyTitle => 'Money Module';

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
  String get settingsMemberNameLabel => 'Member Name';

  @override
  String get settingsMemberDobLabel => 'Date of Birth (dd/MM/yyyy)';

  @override
  String get settingsMemberSexLabel => 'Biological Sex (for ABS Life Tables)';

  @override
  String get settingsSexFemale => 'Female';

  @override
  String get settingsSexMale => 'Male';

  @override
  String get settingsMemberAdded => 'Member added.';

  @override
  String get settingsDeleteMember => 'Remove member';

  @override
  String get settingsNoMembers => 'No household members added yet.';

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
  String get settingsRestoreSuccess => 'Backup snapshot restored cleanly.';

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
  String get moduleTimeTitle => 'Time Module';

  @override
  String get moduleTimeDescription =>
      'ABS life expectancy percentile tables and personalised longevity calculator (Sub-Phase 1.2).';

  @override
  String get moduleMoneyTitle => 'Money Module';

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
  String get settingsMemberNameLabel => 'Member Name';

  @override
  String get settingsMemberDobLabel => 'Date of Birth (dd/MM/yyyy)';

  @override
  String get settingsMemberSexLabel => 'Biological Sex (for ABS Life Tables)';

  @override
  String get settingsSexFemale => 'Female';

  @override
  String get settingsSexMale => 'Male';

  @override
  String get settingsMemberAdded => 'Member added.';

  @override
  String get settingsDeleteMember => 'Remove member';

  @override
  String get settingsNoMembers => 'No household members added yet.';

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
  String get settingsRestoreSuccess => 'Backup snapshot restored cleanly.';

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
