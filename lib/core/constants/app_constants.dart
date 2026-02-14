class AppConstants {
  static const String appName = 'Dopamine War';

  // XP Configuration
  static const int baseResistXp = 10;
  static const int baseReplaceXp = 15;
  static const int continuePenalty = -5;
  static const double nighttimeMultiplier = 1.5;
  static const double consecutiveResistBonus = 0.2;

  // Reflection Configuration
  static const int minimumReflectionTimeSeconds = 10;
  static const int minimumReflectionCharacters = 10;

  // Stability Configuration
  static const double maxStability = 100.0;
  static const double stabilityDecayPerFailure = 15.0;
  static const double stabilityGainPerResist = 5.0;
  static const double criticalStabilityThreshold = 30.0;

  // Level Configuration
  static const Map<int, String> levelThresholds = {
    0: 'Wanderer',
    100: 'Seeker',
    300: 'Warrior',
    700: 'Guardian',
    1500: 'Master',
    3000: 'Ascended',
  };

  // Level Downgrade
  static const int consecutiveFailuresForDowngrade = 5;
  static const double stabilityThresholdForDowngrade = 20.0;

  // Animation Durations
  static const int xpAnimationDurationMs = 800;
  static const int stabilityAnimationDurationMs = 600;
  static const int timerTickMs = 100;

  // UI Configuration
  static const double borderRadiusDefault = 12.0;
  static const double borderRadiusLarge = 20.0;
  static const double paddingDefault = 16.0;
  static const double paddingLarge = 24.0;
}
