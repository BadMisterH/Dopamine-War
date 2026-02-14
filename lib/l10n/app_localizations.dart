import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('fr'),
  ];

  /// The application name
  ///
  /// In en, this message translates to:
  /// **'Dopamine War'**
  String get appName;

  /// Title shown on home screen
  ///
  /// In en, this message translates to:
  /// **'DOPAMINE WAR'**
  String get homeTitle;

  /// Main subtitle on home screen
  ///
  /// In en, this message translates to:
  /// **'Discipline is built,\nnot wished.'**
  String get homeSubtitle;

  /// Button to trigger impulse interception
  ///
  /// In en, this message translates to:
  /// **'SIMULATE_IMPULSE'**
  String get simulateImpulse;

  /// Label for level display
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get levelLabel;

  /// Label for experience points
  ///
  /// In en, this message translates to:
  /// **'XP'**
  String get xpLabel;

  /// Shows XP needed to reach next level
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to next level'**
  String xpToNextLevel(int xp);

  /// Label for total resists count
  ///
  /// In en, this message translates to:
  /// **'Resists'**
  String get resists;

  /// Label for total failures count
  ///
  /// In en, this message translates to:
  /// **'Failures'**
  String get failures;

  /// Label for stability section
  ///
  /// In en, this message translates to:
  /// **'STABILITY'**
  String get stability;

  /// Warning message when stability is critically low
  ///
  /// In en, this message translates to:
  /// **'Critical stability! Risk of level downgrade.'**
  String get stabilityCritical;

  /// Title on interception screen
  ///
  /// In en, this message translates to:
  /// **'IMPULSE INTERCEPTED'**
  String get impulseIntercepted;

  /// Main question prompt on interception screen
  ///
  /// In en, this message translates to:
  /// **'What are you avoiding\nright now?'**
  String get reflectionPrompt;

  /// Subtitle encouragement on interception screen
  ///
  /// In en, this message translates to:
  /// **'Be honest with yourself.'**
  String get reflectionSubtitle;

  /// Placeholder text in reflection input field
  ///
  /// In en, this message translates to:
  /// **'Write the truth here...'**
  String get reflectionPlaceholder;

  /// Shows character count progress
  ///
  /// In en, this message translates to:
  /// **'{current} / {min} characters'**
  String characterCount(int current, int min);

  /// Message when minimum reflection time is reached
  ///
  /// In en, this message translates to:
  /// **'Reflection time complete'**
  String get reflectionComplete;

  /// Timer message showing remaining seconds
  ///
  /// In en, this message translates to:
  /// **'Wait {seconds} seconds...'**
  String waitSeconds(int seconds);

  /// Resist button label
  ///
  /// In en, this message translates to:
  /// **'RESIST'**
  String get resist;

  /// Subtitle for resist button
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · Gain stability'**
  String resistSubtitle(int xp);

  /// Replace button label
  ///
  /// In en, this message translates to:
  /// **'REPLACE'**
  String get replace;

  /// Subtitle for replace button
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · Do something productive'**
  String replaceSubtitle(int xp);

  /// Continue anyway button label
  ///
  /// In en, this message translates to:
  /// **'Continue Anyway'**
  String get continueAnyway;

  /// Subtitle for continue anyway button
  ///
  /// In en, this message translates to:
  /// **'{xp} XP · Lose stability'**
  String continueAnywaySubtitle(String xp);

  /// Snackbar message when user fails
  ///
  /// In en, this message translates to:
  /// **'Stability decreased. Try to resist next time.'**
  String get stabilityDecreased;

  /// Snackbar message when user succeeds
  ///
  /// In en, this message translates to:
  /// **'XP gained! Keep building discipline.'**
  String get xpGained;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorMessage(String error);

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Language setting label
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// French language option
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// Notifications setting label
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Sound effects setting label
  ///
  /// In en, this message translates to:
  /// **'Sound Effects'**
  String get sound;

  /// Level 0 name
  ///
  /// In en, this message translates to:
  /// **'Wanderer'**
  String get levelWanderer;

  /// Level 1 name
  ///
  /// In en, this message translates to:
  /// **'Seeker'**
  String get levelSeeker;

  /// Level 2 name
  ///
  /// In en, this message translates to:
  /// **'Warrior'**
  String get levelWarrior;

  /// Level 3 name
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get levelGuardian;

  /// Level 4 name
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get levelMaster;

  /// Level 5 name
  ///
  /// In en, this message translates to:
  /// **'Ascended'**
  String get levelAscended;

  /// System status label
  ///
  /// In en, this message translates to:
  /// **'SYSTEM_STATUS'**
  String get systemStatus;

  /// Online status badge
  ///
  /// In en, this message translates to:
  /// **'ONLINE'**
  String get online;

  /// Identity integrity score label
  ///
  /// In en, this message translates to:
  /// **'IDENTITY_INTEGRITY'**
  String get identityIntegrity;

  /// Points gained since last sync
  ///
  /// In en, this message translates to:
  /// **'+{points}pts SINCE LAST SYNC'**
  String sinceLastSync(int points);

  /// Resistances stat label
  ///
  /// In en, this message translates to:
  /// **'RESISTANCES'**
  String get resistances;

  /// Time saved stat label
  ///
  /// In en, this message translates to:
  /// **'SAVED'**
  String get saved;

  /// Streak stat label
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get streak;

  /// Recent interceptions section title
  ///
  /// In en, this message translates to:
  /// **'RECENT_INTERCEPTIONS'**
  String get recentInterceptions;

  /// View all action label
  ///
  /// In en, this message translates to:
  /// **'VIEW ALL'**
  String get viewAll;

  /// Protocol adherence section title
  ///
  /// In en, this message translates to:
  /// **'PROTOCOL_ADHERENCE'**
  String get protocolAdherence;

  /// Weekly target label
  ///
  /// In en, this message translates to:
  /// **'WEEKLY_TARGET'**
  String get weeklyTarget;

  /// Empty state message
  ///
  /// In en, this message translates to:
  /// **'NO_DATA_AVAILABLE'**
  String get noDataAvailable;

  /// Logs screen title
  ///
  /// In en, this message translates to:
  /// **'INTERCEPTION_LOGS'**
  String get interceptionLogs;

  /// Recording status badge
  ///
  /// In en, this message translates to:
  /// **'RECORDING'**
  String get recording;

  /// Empty logs state
  ///
  /// In en, this message translates to:
  /// **'NO_LOGS_RECORDED'**
  String get noLogsRecorded;

  /// Empty logs subtitle
  ///
  /// In en, this message translates to:
  /// **'Interceptions will appear here'**
  String get interceptionsWillAppear;

  /// Stats screen title
  ///
  /// In en, this message translates to:
  /// **'DATA_ANALYTICS'**
  String get dataAnalytics;

  /// Live sync status badge
  ///
  /// In en, this message translates to:
  /// **'LIVE_SYNC'**
  String get liveSync;

  /// Weekly overview section
  ///
  /// In en, this message translates to:
  /// **'WEEKLY_OVERVIEW'**
  String get weeklyOverview;

  /// Adherence percentage badge
  ///
  /// In en, this message translates to:
  /// **'{percent}% ADHERENCE'**
  String adherence(int percent);

  /// Time reclaimed stat label
  ///
  /// In en, this message translates to:
  /// **'TIME_RECLAIMED'**
  String get timeReclaimed;

  /// Resistance rate stat label
  ///
  /// In en, this message translates to:
  /// **'RESISTANCE_RATE'**
  String get resistanceRate;

  /// Peak stability stat label
  ///
  /// In en, this message translates to:
  /// **'PEAK_STABILITY'**
  String get peakStability;

  /// Identity score stat label
  ///
  /// In en, this message translates to:
  /// **'IDENTITY_SCORE'**
  String get identityScore;

  /// Heatmap section title
  ///
  /// In en, this message translates to:
  /// **'INTERCEPTION_HEATMAP'**
  String get interceptionHeatmap;

  /// Achievements section title
  ///
  /// In en, this message translates to:
  /// **'NEURAL_ACHIEVEMENTS'**
  String get neuralAchievements;

  /// Identity profile screen title
  ///
  /// In en, this message translates to:
  /// **'IDENTITY_PROFILE'**
  String get identityProfile;

  /// Identity profile description
  ///
  /// In en, this message translates to:
  /// **'Build your digital identity\nthrough consistent resistance'**
  String get buildIdentity;

  /// Neural signature label
  ///
  /// In en, this message translates to:
  /// **'NEURAL_SIGNATURE'**
  String get neuralSignature;

  /// Locked status label
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get locked;

  /// Upgrade button label
  ///
  /// In en, this message translates to:
  /// **'UPGRADE TO UNLOCK'**
  String get upgradeToUnlock;

  /// Interception screen header
  ///
  /// In en, this message translates to:
  /// **'INTERCEPTION_ACTIVE'**
  String get interceptionActive;

  /// Main interception question
  ///
  /// In en, this message translates to:
  /// **'Are you sure you\nwant to proceed?'**
  String get areYouSure;

  /// Protocol violation message
  ///
  /// In en, this message translates to:
  /// **'PROTOCOL_VIOLATION_DETECTED\nDOPAMINE_REQUEST_INTERCEPTED'**
  String get protocolViolation;

  /// Time since last use label
  ///
  /// In en, this message translates to:
  /// **'TIME_SINCE_LAST'**
  String get timeSinceLastUse;

  /// Opens today stat label
  ///
  /// In en, this message translates to:
  /// **'OPENS_TODAY'**
  String get opensToday;

  /// Estimated cost stat label
  ///
  /// In en, this message translates to:
  /// **'EST._COST'**
  String get estCost;

  /// 5 minute timer button
  ///
  /// In en, this message translates to:
  /// **'SET 5M TIMER'**
  String get set5mTimer;

  /// Proceed anyway text button
  ///
  /// In en, this message translates to:
  /// **'PROCEED ANYWAY'**
  String get proceedAnyway;

  /// System footer on interception
  ///
  /// In en, this message translates to:
  /// **'SYSTEM: AWAITING CONSCIOUS DECISION'**
  String get systemAwaitingDecision;

  /// Reflection bottom sheet title
  ///
  /// In en, this message translates to:
  /// **'REFLECTION_PROTOCOL'**
  String get reflectionProtocol;

  /// Reflection sheet subtitle
  ///
  /// In en, this message translates to:
  /// **'Take a moment to reflect before confirming'**
  String get reflectBeforeConfirm;

  /// Ready state in reflection
  ///
  /// In en, this message translates to:
  /// **'READY TO CONFIRM'**
  String get readyToConfirm;

  /// Confirm resist button
  ///
  /// In en, this message translates to:
  /// **'CONFIRM RESIST'**
  String get confirmResist;

  /// Reflection text field hint
  ///
  /// In en, this message translates to:
  /// **'Why do you want to resist?'**
  String get whyResist;

  /// Success snackbar message
  ///
  /// In en, this message translates to:
  /// **'RESISTANCE LOGGED (+XP)'**
  String get resistanceLogged;

  /// Failure snackbar message
  ///
  /// In en, this message translates to:
  /// **'STABILITY DECREASED'**
  String get stabilityDecreasedShort;

  /// Timer set confirmation
  ///
  /// In en, this message translates to:
  /// **'5M TIMER SET'**
  String get timerSet;

  /// Dashboard system footer
  ///
  /// In en, this message translates to:
  /// **'SYSTEM: ALL PROTOCOLS ACTIVE'**
  String get systemAllProtocols;

  /// Stats system footer
  ///
  /// In en, this message translates to:
  /// **'SYSTEM: ANALYTICS ENGINE ACTIVE'**
  String get systemAnalytics;

  /// Identity profile system footer
  ///
  /// In en, this message translates to:
  /// **'SYSTEM: FEATURE PENDING'**
  String get systemFeaturePending;

  /// Today label for interception timestamps
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get todayLabel;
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
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
