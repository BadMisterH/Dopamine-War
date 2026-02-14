import 'package:hive/hive.dart';
import 'package:dopamine_war/features/gamification/domain/entities/player_profile.dart';

part 'player_profile_model.g.dart';

@HiveType(typeId: 0)
class PlayerProfileModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int totalXp;

  @HiveField(2)
  final int currentLevelXp;

  @HiveField(3)
  final String currentLevel;

  @HiveField(4)
  final double stability;

  @HiveField(5)
  final int consecutiveResists;

  @HiveField(6)
  final int consecutiveFailures;

  @HiveField(7)
  final int totalResists;

  @HiveField(8)
  final int totalFailures;

  @HiveField(9)
  final DateTime createdAt;

  @HiveField(10)
  final DateTime lastUpdatedAt;

  PlayerProfileModel({
    required this.id,
    required this.totalXp,
    required this.currentLevelXp,
    required this.currentLevel,
    required this.stability,
    required this.consecutiveResists,
    required this.consecutiveFailures,
    required this.totalResists,
    required this.totalFailures,
    required this.createdAt,
    required this.lastUpdatedAt,
  });

  factory PlayerProfileModel.fromEntity(PlayerProfile profile) {
    return PlayerProfileModel(
      id: profile.id,
      totalXp: profile.totalXp,
      currentLevelXp: profile.currentLevelXp,
      currentLevel: profile.currentLevel,
      stability: profile.stability,
      consecutiveResists: profile.consecutiveResists,
      consecutiveFailures: profile.consecutiveFailures,
      totalResists: profile.totalResists,
      totalFailures: profile.totalFailures,
      createdAt: profile.createdAt,
      lastUpdatedAt: profile.lastUpdatedAt,
    );
  }

  PlayerProfile toEntity() {
    return PlayerProfile(
      id: id,
      totalXp: totalXp,
      currentLevelXp: currentLevelXp,
      currentLevel: currentLevel,
      stability: stability,
      consecutiveResists: consecutiveResists,
      consecutiveFailures: consecutiveFailures,
      totalResists: totalResists,
      totalFailures: totalFailures,
      createdAt: createdAt,
      lastUpdatedAt: lastUpdatedAt,
    );
  }
}
