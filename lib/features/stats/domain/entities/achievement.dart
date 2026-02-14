import 'package:flutter/material.dart';

class Achievement {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final bool Function(AchievementContext context) condition;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.condition,
  });

  bool isUnlockedWith(AchievementContext context) => condition(context);
}

class AchievementContext {
  final int totalResists;
  final int totalXp;
  final int consecutiveResists;
  final int streakDays;
  final double stability;
  final int totalInterceptions;

  const AchievementContext({
    required this.totalResists,
    required this.totalXp,
    required this.consecutiveResists,
    required this.streakDays,
    required this.stability,
    required this.totalInterceptions,
  });
}

class UnlockedAchievement {
  final Achievement achievement;
  final bool isUnlocked;

  const UnlockedAchievement({
    required this.achievement,
    required this.isUnlocked,
  });

  IconData get icon => achievement.icon;
  String get title => achievement.title;
  String get description => achievement.description;
}
