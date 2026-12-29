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
  /// **'Informational tool only â€” RetireMate does not provide licensed financial, tax, legal, or medical advice.'**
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
  /// **'Phase 2 Modules (Holistic â€” Upcoming)'**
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
  /// **'Time Module'**
  String get moduleTimeTitle;

  /// No description provided for @moduleTimeDescription.
  ///
  /// In en, this message translates to:
  /// **'ABS life expectancy percentile tables and personalised longevity calculator (Sub-Phase 1.2).'**
  String get moduleTimeDescription;

  /// No description provided for @moduleMoneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Money Module'**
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

  /// No description provided for @settingsRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup snapshot restored cleanly.'**
  String get settingsRestoreSuccess;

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
