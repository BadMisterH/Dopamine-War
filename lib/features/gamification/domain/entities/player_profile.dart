import 'package:equatable/equatable.dart';

class PlayerProfile extends Equatable {
  final String id;
  final int totalXp;
  final int currentLevelXp;
  final String currentLevel;
  final double stability;
  final int consecutiveResists;
  final int consecutiveFailures;
  final int totalResists;
  final int totalFailures;
  final DateTime createdAt;
  final DateTime lastUpdatedAt;

  const PlayerProfile({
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

  factory PlayerProfile.initial() {
    final now = DateTime.now();
    return PlayerProfile(
      id: 'player_1',
      totalXp: 0,
      currentLevelXp: 0,
      currentLevel: 'Wanderer',
      stability: 100.0,
      consecutiveResists: 0,
      consecutiveFailures: 0,
      totalResists: 0,
      totalFailures: 0,
      createdAt: now,
      lastUpdatedAt: now,
    );
  }

  PlayerProfile copyWith({
    String? id,
    int? totalXp,
    int? currentLevelXp,
    String? currentLevel,
    double? stability,
    int? consecutiveResists,
    int? consecutiveFailures,
    int? totalResists,
    int? totalFailures,
    DateTime? createdAt,
    DateTime? lastUpdatedAt,
  }) {
    return PlayerProfile(
      id: id ?? this.id,
      totalXp: totalXp ?? this.totalXp,
      currentLevelXp: currentLevelXp ?? this.currentLevelXp,
      currentLevel: currentLevel ?? this.currentLevel,
      stability: stability ?? this.stability,
      consecutiveResists: consecutiveResists ?? this.consecutiveResists,
      consecutiveFailures: consecutiveFailures ?? this.consecutiveFailures,
      totalResists: totalResists ?? this.totalResists,
      totalFailures: totalFailures ?? this.totalFailures,
      createdAt: createdAt ?? this.createdAt,
      lastUpdatedAt: lastUpdatedAt ?? this.lastUpdatedAt,
    );
  }

  int get xpToNextLevel {
    final levels = [0, 100, 300, 700, 1500, 3000];
    final currentIndex = levels.indexWhere((xp) => totalXp < xp);
    if (currentIndex == -1) return 0;
    return levels[currentIndex] - totalXp;
  }

  double get levelProgress {
    final levels = [0, 100, 300, 700, 1500, 3000];
    final currentIndex = levels.lastIndexWhere((xp) => totalXp >= xp);
    if (currentIndex == -1 || currentIndex == levels.length - 1) return 1.0;

    final currentLevelXp = levels[currentIndex];
    final nextLevelXp = levels[currentIndex + 1];
    final progress = (totalXp - currentLevelXp) / (nextLevelXp - currentLevelXp);
    return progress.clamp(0.0, 1.0);
  }

  bool get isStabilityCritical => stability <= 30.0;
  bool get isAtRiskOfDowngrade => consecutiveFailures >= 3 || stability <= 20.0;

  @override
  List<Object?> get props => [
        id,
        totalXp,
        currentLevelXp,
        currentLevel,
        stability,
        consecutiveResists,
        consecutiveFailures,
        totalResists,
        totalFailures,
        createdAt,
        lastUpdatedAt,
      ];
}
