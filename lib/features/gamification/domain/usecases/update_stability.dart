import 'package:dopamine_war/core/constants/app_constants.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

class UpdateStability {
  double execute({
    required double currentStability,
    required UserChoice choice,
  }) {
    double newStability = currentStability;

    switch (choice) {
      case UserChoice.resist:
      case UserChoice.replace:
        newStability += AppConstants.stabilityGainPerResist;
        break;
      case UserChoice.continueAnyway:
        newStability -= AppConstants.stabilityDecayPerFailure;
        break;
    }

    return newStability.clamp(0.0, AppConstants.maxStability);
  }
}
