import 'package:dopamine_war/core/constants/app_constants.dart';

class CheckLevelProgression {
  String execute(int totalXp) {
    String currentLevel = 'Wanderer';

    AppConstants.levelThresholds.forEach((threshold, levelName) {
      if (totalXp >= threshold) {
        currentLevel = levelName;
      }
    });

    return currentLevel;
  }

  bool shouldLevelUp(int oldXp, int newXp) {
    return execute(oldXp) != execute(newXp) && newXp > oldXp;
  }

  bool shouldLevelDown({
    required int consecutiveFailures,
    required double stability,
  }) {
    return consecutiveFailures >= AppConstants.consecutiveFailuresForDowngrade ||
        stability <= AppConstants.stabilityThresholdForDowngrade;
  }
}
