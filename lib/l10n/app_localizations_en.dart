// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Dopamine War';

  @override
  String get homeTitle => 'DOPAMINE WAR';

  @override
  String get homeSubtitle => 'Discipline is built,\nnot wished.';

  @override
  String get simulateImpulse => 'SIMULATE_IMPULSE';

  @override
  String get levelLabel => 'LEVEL';

  @override
  String get xpLabel => 'XP';

  @override
  String xpToNextLevel(int xp) {
    return '$xp XP to next level';
  }

  @override
  String get resists => 'Resists';

  @override
  String get failures => 'Failures';

  @override
  String get stability => 'STABILITY';

  @override
  String get stabilityCritical =>
      'Critical stability! Risk of level downgrade.';

  @override
  String get impulseIntercepted => 'IMPULSE INTERCEPTED';

  @override
  String get reflectionPrompt => 'What are you avoiding\nright now?';

  @override
  String get reflectionSubtitle => 'Be honest with yourself.';

  @override
  String get reflectionPlaceholder => 'Write the truth here...';

  @override
  String characterCount(int current, int min) {
    return '$current / $min characters';
  }

  @override
  String get reflectionComplete => 'Reflection time complete';

  @override
  String waitSeconds(int seconds) {
    return 'Wait $seconds seconds...';
  }

  @override
  String get resist => 'RESIST';

  @override
  String resistSubtitle(int xp) {
    return '+$xp XP · Gain stability';
  }

  @override
  String get replace => 'REPLACE';

  @override
  String replaceSubtitle(int xp) {
    return '+$xp XP · Do something productive';
  }

  @override
  String get continueAnyway => 'Continue Anyway';

  @override
  String continueAnywaySubtitle(String xp) {
    return '$xp XP · Lose stability';
  }

  @override
  String get stabilityDecreased =>
      'Stability decreased. Try to resist next time.';

  @override
  String get xpGained => 'XP gained! Keep building discipline.';

  @override
  String errorMessage(String error) {
    return 'Error: $error';
  }

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get notifications => 'Notifications';

  @override
  String get sound => 'Sound Effects';

  @override
  String get levelWanderer => 'Wanderer';

  @override
  String get levelSeeker => 'Seeker';

  @override
  String get levelWarrior => 'Warrior';

  @override
  String get levelGuardian => 'Guardian';

  @override
  String get levelMaster => 'Master';

  @override
  String get levelAscended => 'Ascended';

  @override
  String get systemStatus => 'SYSTEM_STATUS';

  @override
  String get online => 'ONLINE';

  @override
  String get identityIntegrity => 'IDENTITY_INTEGRITY';

  @override
  String sinceLastSync(int points) {
    return '+${points}pts SINCE LAST SYNC';
  }

  @override
  String get resistances => 'RESISTANCES';

  @override
  String get saved => 'SAVED';

  @override
  String get streak => 'STREAK';

  @override
  String get recentInterceptions => 'RECENT_INTERCEPTIONS';

  @override
  String get viewAll => 'VIEW ALL';

  @override
  String get protocolAdherence => 'PROTOCOL_ADHERENCE';

  @override
  String get weeklyTarget => 'WEEKLY_TARGET';

  @override
  String get noDataAvailable => 'NO_DATA_AVAILABLE';

  @override
  String get interceptionLogs => 'INTERCEPTION_LOGS';

  @override
  String get recording => 'RECORDING';

  @override
  String get noLogsRecorded => 'NO_LOGS_RECORDED';

  @override
  String get interceptionsWillAppear => 'Interceptions will appear here';

  @override
  String get dataAnalytics => 'DATA_ANALYTICS';

  @override
  String get liveSync => 'LIVE_SYNC';

  @override
  String get weeklyOverview => 'WEEKLY_OVERVIEW';

  @override
  String adherence(int percent) {
    return '$percent% ADHERENCE';
  }

  @override
  String get timeReclaimed => 'TIME_RECLAIMED';

  @override
  String get resistanceRate => 'RESISTANCE_RATE';

  @override
  String get peakStability => 'PEAK_STABILITY';

  @override
  String get identityScore => 'IDENTITY_SCORE';

  @override
  String get interceptionHeatmap => 'INTERCEPTION_HEATMAP';

  @override
  String get neuralAchievements => 'NEURAL_ACHIEVEMENTS';

  @override
  String get identityProfile => 'IDENTITY_PROFILE';

  @override
  String get buildIdentity =>
      'Build your digital identity\nthrough consistent resistance';

  @override
  String get neuralSignature => 'NEURAL_SIGNATURE';

  @override
  String get locked => 'LOCKED';

  @override
  String get upgradeToUnlock => 'UPGRADE TO UNLOCK';

  @override
  String get interceptionActive => 'INTERCEPTION_ACTIVE';

  @override
  String get areYouSure => 'Are you sure you\nwant to proceed?';

  @override
  String get protocolViolation =>
      'PROTOCOL_VIOLATION_DETECTED\nDOPAMINE_REQUEST_INTERCEPTED';

  @override
  String get timeSinceLastUse => 'TIME_SINCE_LAST';

  @override
  String get opensToday => 'OPENS_TODAY';

  @override
  String get estCost => 'EST._COST';

  @override
  String get set5mTimer => 'SET 5M TIMER';

  @override
  String get proceedAnyway => 'PROCEED ANYWAY';

  @override
  String get systemAwaitingDecision => 'SYSTEM: AWAITING CONSCIOUS DECISION';

  @override
  String get reflectionProtocol => 'REFLECTION_PROTOCOL';

  @override
  String get reflectBeforeConfirm =>
      'Take a moment to reflect before confirming';

  @override
  String get readyToConfirm => 'READY TO CONFIRM';

  @override
  String get confirmResist => 'CONFIRM RESIST';

  @override
  String get whyResist => 'Why do you want to resist?';

  @override
  String get resistanceLogged => 'RESISTANCE LOGGED (+XP)';

  @override
  String get stabilityDecreasedShort => 'STABILITY DECREASED';

  @override
  String get timerSet => '5M TIMER SET';

  @override
  String get systemAllProtocols => 'SYSTEM: ALL PROTOCOLS ACTIVE';

  @override
  String get systemAnalytics => 'SYSTEM: ANALYTICS ENGINE ACTIVE';

  @override
  String get systemFeaturePending => 'SYSTEM: FEATURE PENDING';

  @override
  String get todayLabel => 'TODAY';
}
