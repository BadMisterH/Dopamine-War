import 'package:hive/hive.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

part 'interception_event_model.g.dart';

@HiveType(typeId: 2)
class InterceptionEventModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String appPackageName;

  @HiveField(2)
  final String appName;

  @HiveField(3)
  final String reflectionText;

  @HiveField(4)
  final int userChoiceIndex;

  @HiveField(5)
  final int xpGained;

  @HiveField(6)
  final DateTime timestamp;

  @HiveField(7)
  final int reflectionDurationSeconds;

  InterceptionEventModel({
    required this.id,
    required this.appPackageName,
    required this.appName,
    required this.reflectionText,
    required this.userChoiceIndex,
    required this.xpGained,
    required this.timestamp,
    required this.reflectionDurationSeconds,
  });

  factory InterceptionEventModel.fromEntity(InterceptionEvent event) {
    return InterceptionEventModel(
      id: event.id,
      appPackageName: event.appPackageName,
      appName: event.appName,
      reflectionText: event.reflectionText,
      userChoiceIndex: event.userChoice.index,
      xpGained: event.xpGained,
      timestamp: event.timestamp,
      reflectionDurationSeconds: event.reflectionDuration.inSeconds,
    );
  }

  InterceptionEvent toEntity() {
    return InterceptionEvent(
      id: id,
      appPackageName: appPackageName,
      appName: appName,
      reflectionText: reflectionText,
      userChoice: UserChoice.values[userChoiceIndex],
      xpGained: xpGained,
      timestamp: timestamp,
      reflectionDuration: Duration(seconds: reflectionDurationSeconds),
    );
  }
}
