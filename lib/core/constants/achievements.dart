import 'package:flutter/material.dart';
import 'package:dopamine_war/features/stats/domain/entities/achievement.dart';

class AppAchievements {
  static final List<Achievement> all = [
    Achievement(
      id: 'first_resist',
      title: 'FIRST_RESIST',
      description: 'Resist your first impulse',
      icon: Icons.shield_outlined,
      condition: (ctx) => ctx.totalResists >= 1,
    ),
    Achievement(
      id: 'streak_3',
      title: 'STREAK_3',
      description: '3 consecutive resists',
      icon: Icons.local_fire_department_outlined,
      condition: (ctx) => ctx.consecutiveResists >= 3,
    ),
    Achievement(
      id: 'streak_7',
      title: 'STREAK_7',
      description: '7 consecutive resists',
      icon: Icons.whatshot_outlined,
      condition: (ctx) => ctx.consecutiveResists >= 7,
    ),
    Achievement(
      id: 'resist_10',
      title: 'RESIST_10',
      description: '10 total resists',
      icon: Icons.military_tech_outlined,
      condition: (ctx) => ctx.totalResists >= 10,
    ),
    Achievement(
      id: 'resist_50',
      title: 'RESIST_50',
      description: '50 total resists',
      icon: Icons.workspace_premium_outlined,
      condition: (ctx) => ctx.totalResists >= 50,
    ),
    Achievement(
      id: 'resist_100',
      title: 'CENTURION',
      description: '100 total resists',
      icon: Icons.emoji_events_outlined,
      condition: (ctx) => ctx.totalResists >= 100,
    ),
    Achievement(
      id: 'xp_500',
      title: 'XP_500',
      description: 'Earn 500 XP',
      icon: Icons.bolt_outlined,
      condition: (ctx) => ctx.totalXp >= 500,
    ),
    Achievement(
      id: 'xp_1000',
      title: 'XP_MASTER',
      description: 'Earn 1000 XP',
      icon: Icons.diamond_outlined,
      condition: (ctx) => ctx.totalXp >= 1000,
    ),
    Achievement(
      id: 'stability_max',
      title: 'STABLE_CORE',
      description: 'Reach 100% stability',
      icon: Icons.favorite_outlined,
      condition: (ctx) => ctx.stability >= 100.0,
    ),
    Achievement(
      id: 'intercepted_25',
      title: 'WATCHDOG',
      description: '25 interceptions handled',
      icon: Icons.visibility_outlined,
      condition: (ctx) => ctx.totalInterceptions >= 25,
    ),
    Achievement(
      id: 'streak_14',
      title: 'FORTNIGHT',
      description: '14 consecutive resists',
      icon: Icons.auto_awesome_outlined,
      condition: (ctx) => ctx.consecutiveResists >= 14,
    ),
    Achievement(
      id: 'streak_30',
      title: 'ASCENDED',
      description: '30 consecutive resists',
      icon: Icons.rocket_launch_outlined,
      condition: (ctx) => ctx.consecutiveResists >= 30,
    ),
  ];
}
