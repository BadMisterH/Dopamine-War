import 'package:dopamine_war/core/constants/app_constants.dart';

enum UserChoice {
  resist,
  replace,
  continueAnyway,
}

class CalculateXpGain {
  int execute({
    required UserChoice choice,
    required int consecutiveResists,
    bool isNighttime = false,
  }) {
    if (choice == UserChoice.continueAnyway) {
      return AppConstants.continuePenalty;
    }

    int baseXp = choice == UserChoice.resist
        ? AppConstants.baseResistXp
        : AppConstants.baseReplaceXp;

    if (isNighttime) {
      baseXp = (baseXp * AppConstants.nighttimeMultiplier).toInt();
    }

    if (consecutiveResists > 0) {
      final bonus = (baseXp * AppConstants.consecutiveResistBonus * consecutiveResists).toInt();
      baseXp += bonus;
    }

    return baseXp;
  }
}
