// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Guerre Dopamine';

  @override
  String get homeTitle => 'GUERRE DOPAMINE';

  @override
  String get homeSubtitle => 'La discipline se construit,\nne se souhaite pas.';

  @override
  String get simulateImpulse => 'SIMULATE_IMPULSE';

  @override
  String get levelLabel => 'NIVEAU';

  @override
  String get xpLabel => 'XP';

  @override
  String xpToNextLevel(int xp) {
    return '$xp XP jusqu\'au prochain niveau';
  }

  @override
  String get resists => 'Résistances';

  @override
  String get failures => 'Échecs';

  @override
  String get stability => 'STABILITÉ';

  @override
  String get stabilityCritical =>
      'Stabilité critique ! Risque de rétrogradation.';

  @override
  String get impulseIntercepted => 'IMPULSION INTERCEPTÉE';

  @override
  String get reflectionPrompt => 'Qu\'est-ce que tu évites\nen ce moment ?';

  @override
  String get reflectionSubtitle => 'Sois honnête avec toi-même.';

  @override
  String get reflectionPlaceholder => 'Écris la vérité ici...';

  @override
  String characterCount(int current, int min) {
    return '$current / $min caractères';
  }

  @override
  String get reflectionComplete => 'Temps de réflexion terminé';

  @override
  String waitSeconds(int seconds) {
    return 'Attends $seconds secondes...';
  }

  @override
  String get resist => 'RÉSISTER';

  @override
  String resistSubtitle(int xp) {
    return '+$xp XP · Gagner en stabilité';
  }

  @override
  String get replace => 'REMPLACER';

  @override
  String replaceSubtitle(int xp) {
    return '+$xp XP · Faire quelque chose de productif';
  }

  @override
  String get continueAnyway => 'Continuer Quand Même';

  @override
  String continueAnywaySubtitle(String xp) {
    return '$xp XP · Perdre de la stabilité';
  }

  @override
  String get stabilityDecreased =>
      'Stabilité diminuée. Essaie de résister la prochaine fois.';

  @override
  String get xpGained => 'XP gagnés ! Continue à construire ta discipline.';

  @override
  String errorMessage(String error) {
    return 'Erreur : $error';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get english => 'English';

  @override
  String get french => 'Français';

  @override
  String get notifications => 'Notifications';

  @override
  String get sound => 'Effets Sonores';

  @override
  String get levelWanderer => 'Vagabond';

  @override
  String get levelSeeker => 'Chercheur';

  @override
  String get levelWarrior => 'Guerrier';

  @override
  String get levelGuardian => 'Gardien';

  @override
  String get levelMaster => 'Maître';

  @override
  String get levelAscended => 'Transcendé';

  @override
  String get systemStatus => 'SYSTEM_STATUS';

  @override
  String get online => 'ONLINE';

  @override
  String get identityIntegrity => 'IDENTITY_INTEGRITY';

  @override
  String sinceLastSync(int points) {
    return '+${points}pts DEPUIS DERNIÈRE SYNC';
  }

  @override
  String get resistances => 'RESISTANCES';

  @override
  String get saved => 'SAUVÉ';

  @override
  String get streak => 'SÉRIE';

  @override
  String get recentInterceptions => 'INTERCEPTIONS_RÉCENTES';

  @override
  String get viewAll => 'TOUT VOIR';

  @override
  String get protocolAdherence => 'PROTOCOL_ADHERENCE';

  @override
  String get weeklyTarget => 'OBJECTIF_HEBDO';

  @override
  String get noDataAvailable => 'AUCUNE_DONNÉE';

  @override
  String get interceptionLogs => 'JOURNAL_INTERCEPTIONS';

  @override
  String get recording => 'ENREGISTREMENT';

  @override
  String get noLogsRecorded => 'AUCUN_LOG';

  @override
  String get interceptionsWillAppear => 'Les interceptions apparaîtront ici';

  @override
  String get dataAnalytics => 'DATA_ANALYTICS';

  @override
  String get liveSync => 'SYNC_LIVE';

  @override
  String get weeklyOverview => 'VUE_HEBDOMADAIRE';

  @override
  String adherence(int percent) {
    return '$percent% ADHÉRENCE';
  }

  @override
  String get timeReclaimed => 'TEMPS_RÉCUPÉRÉ';

  @override
  String get resistanceRate => 'TAUX_RÉSISTANCE';

  @override
  String get peakStability => 'PIC_STABILITÉ';

  @override
  String get identityScore => 'SCORE_IDENTITÉ';

  @override
  String get interceptionHeatmap => 'CARTE_INTERCEPTIONS';

  @override
  String get neuralAchievements => 'SUCCÈS_NEURAUX';

  @override
  String get identityProfile => 'PROFIL_IDENTITÉ';

  @override
  String get buildIdentity =>
      'Construis ton identité digitale\npar une résistance constante';

  @override
  String get neuralSignature => 'SIGNATURE_NEURALE';

  @override
  String get locked => 'VERROUILLÉ';

  @override
  String get upgradeToUnlock => 'AMÉLIORER POUR DÉBLOQUER';

  @override
  String get interceptionActive => 'INTERCEPTION_ACTIVE';

  @override
  String get areYouSure => 'Es-tu sûr de vouloir\ncontinuer ?';

  @override
  String get protocolViolation =>
      'VIOLATION_PROTOCOLE_DÉTECTÉE\nREQUÊTE_DOPAMINE_INTERCEPTÉE';

  @override
  String get timeSinceLastUse => 'TEMPS_DEPUIS';

  @override
  String get opensToday => 'OUVERTURES_AUJOURD\'HUI';

  @override
  String get estCost => 'COÛT_EST.';

  @override
  String get set5mTimer => 'TIMER 5M';

  @override
  String get proceedAnyway => 'CONTINUER QUAND MÊME';

  @override
  String get systemAwaitingDecision =>
      'SYSTÈME: EN ATTENTE DE DÉCISION CONSCIENTE';

  @override
  String get reflectionProtocol => 'PROTOCOLE_RÉFLEXION';

  @override
  String get reflectBeforeConfirm =>
      'Prends un moment pour réfléchir avant de confirmer';

  @override
  String get readyToConfirm => 'PRÊT À CONFIRMER';

  @override
  String get confirmResist => 'CONFIRMER RÉSISTANCE';

  @override
  String get whyResist => 'Pourquoi veux-tu résister ?';

  @override
  String get resistanceLogged => 'RÉSISTANCE ENREGISTRÉE (+XP)';

  @override
  String get stabilityDecreasedShort => 'STABILITÉ DIMINUÉE';

  @override
  String get timerSet => 'TIMER 5M ACTIVÉ';

  @override
  String get systemAllProtocols => 'SYSTÈME: TOUS PROTOCOLES ACTIFS';

  @override
  String get systemAnalytics => 'SYSTÈME: MOTEUR ANALYTIQUE ACTIF';

  @override
  String get systemFeaturePending => 'SYSTÈME: FONCTIONNALITÉ EN ATTENTE';

  @override
  String get todayLabel => 'AUJOURD\'HUI';
}
