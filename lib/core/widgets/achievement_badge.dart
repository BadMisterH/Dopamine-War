import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/features/stats/domain/entities/achievement.dart';

class AchievementBadge extends StatelessWidget {
  final UnlockedAchievement achievement;

  const AchievementBadge({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    final isUnlocked = achievement.isUnlocked;

    return SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : AppColors.backgroundElevated,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isUnlocked ? AppColors.primary : AppColors.border,
                width: 1,
              ),
            ),
            child: Icon(
              achievement.icon,
              color: isUnlocked ? AppColors.primary : AppColors.textTertiary,
              size: 24,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            achievement.title,
            style: AppTypography.statLabel.copyWith(
              color: isUnlocked ? AppColors.textSecondary : AppColors.textTertiary,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
