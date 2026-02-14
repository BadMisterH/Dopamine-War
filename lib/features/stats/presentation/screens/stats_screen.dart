import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/widgets/cyber_card.dart';
import 'package:dopamine_war/core/widgets/status_badge.dart';
import 'package:dopamine_war/core/widgets/stat_tile.dart';
import 'package:dopamine_war/core/widgets/section_header.dart';
import 'package:dopamine_war/core/widgets/weekly_bar_chart.dart';
import 'package:dopamine_war/core/widgets/interception_heatmap.dart';
import 'package:dopamine_war/core/widgets/achievement_badge.dart';
import 'package:dopamine_war/core/widgets/system_footer.dart';
import 'package:dopamine_war/features/stats/presentation/providers/stats_provider.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(statsDataProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: statsAsync.when(
          data: (stats) => _buildContent(context, stats),
          loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
          error: (error, _) => Center(
            child: Text(
              'ERROR: $error',
              style: AppTypography.codeBadge.copyWith(color: AppColors.danger),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, StatsData stats) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Header
          Row(
            children: [
              Text(
                'DATA_ANALYTICS',
                style: AppTypography.sectionLabel.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 12),
              const StatusBadge(label: 'LIVE_SYNC'),
            ],
          ),

          const SizedBox(height: 24),

          // Weekly Overview
          CyberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'WEEKLY_OVERVIEW',
                      style: AppTypography.sectionLabel.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${(stats.weeklyAdherence * 100).toInt()}% ADHERENCE',
                        style: AppTypography.codeBadge.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                WeeklyBarChart(
                  data: stats.weeklyBarData,
                  highlightDay: DateTime.now().weekday,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Stats Grid 2x2
          Row(
            children: [
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: StatTile(
                    value: '${stats.timeReclaimedMinutes}m',
                    label: 'TIME_RECLAIMED',
                    sublabel: '+${stats.timeTodayReclaimedMinutes}m today',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: StatTile(
                    value: '${(stats.resistanceRate * 100).toStringAsFixed(1)}%',
                    label: 'RESISTANCE_RATE',
                    valueColor: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: StatTile(
                    value: '${stats.peakStreak}d',
                    label: 'PEAK_STABILITY',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(16),
                  child: StatTile(
                    value: stats.identityScore.toString(),
                    label: 'IDENTITY_SCORE',
                    sublabel: '/1000',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Heatmap
          const SectionHeader(title: 'INTERCEPTION_HEATMAP'),
          CyberCard(
            child: InterceptionHeatmap(events: stats.last30),
          ),

          const SizedBox(height: 24),

          // Achievements
          const SectionHeader(title: 'NEURAL_ACHIEVEMENTS'),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: stats.achievements.length,
              separatorBuilder: (_, __) => const SizedBox(width: 4),
              itemBuilder: (context, index) {
                return AchievementBadge(
                    achievement: stats.achievements[index]);
              },
            ),
          ),

          const SizedBox(height: 8),
          const SystemFooter(message: 'SYSTEM: ANALYTICS ENGINE ACTIVE'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
