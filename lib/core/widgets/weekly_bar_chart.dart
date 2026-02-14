import 'package:flutter/material.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';

class WeeklyBarChart extends StatelessWidget {
  final Map<int, int> data; // 1=Monday ... 7=Sunday -> value
  final int? highlightDay;

  const WeeklyBarChart({
    super.key,
    required this.data,
    this.highlightDay,
  });

  static const _dayLabels = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  @override
  Widget build(BuildContext context) {
    final maxVal = data.values.isEmpty
        ? 1
        : data.values.reduce((a, b) => a > b ? a : b).clamp(1, 999);

    return Container(
      height: 140,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(7, (i) {
          final dayIndex = i + 1;
          final value = data[dayIndex] ?? 0;
          final barHeight = (value / maxVal) * 80;
          final isHighlighted = highlightDay == dayIndex;
          final isToday = DateTime.now().weekday == dayIndex;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Bar
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    height: barHeight.clamp(4.0, 80.0),
                    decoration: BoxDecoration(
                      color: isHighlighted || isToday
                          ? AppColors.primary
                          : AppColors.primary.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: isHighlighted || isToday
                          ? [
                              BoxShadow(
                                color: AppColors.primaryGlow,
                                blurRadius: 6,
                                spreadRadius: 0,
                              ),
                            ]
                          : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Label
                  Text(
                    _dayLabels[i],
                    style: AppTypography.statLabel.copyWith(
                      color: isHighlighted || isToday
                          ? AppColors.primary
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
