import 'package:equatable/equatable.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

class InterceptionEvent extends Equatable {
  final String id;
  final String appPackageName;
  final String appName;
  final String reflectionText;
  final UserChoice userChoice;
  final int xpGained;
  final DateTime timestamp;
  final Duration reflectionDuration;

  const InterceptionEvent({
    required this.id,
    required this.appPackageName,
    required this.appName,
    required this.reflectionText,
    required this.userChoice,
    required this.xpGained,
    required this.timestamp,
    required this.reflectionDuration,
  });

  @override
  List<Object?> get props => [
        id,
        appPackageName,
        appName,
        reflectionText,
        userChoice,
        xpGained,
        timestamp,
        reflectionDuration,
      ];
}
