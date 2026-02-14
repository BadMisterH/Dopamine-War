import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/core/theme/app_typography.dart';
import 'package:dopamine_war/core/widgets/cyber_card.dart';
import 'package:dopamine_war/core/widgets/status_badge.dart';
import 'package:dopamine_war/core/widgets/stat_tile.dart';
import 'package:dopamine_war/core/widgets/section_header.dart';
import 'package:dopamine_war/core/widgets/interception_list_item.dart';
import 'package:dopamine_war/core/widgets/weekly_bar_chart.dart';
import 'package:dopamine_war/core/widgets/cyber_progress_bar.dart';
import 'package:dopamine_war/core/widgets/system_footer.dart';
import 'package:dopamine_war/features/home/presentation/providers/dashboard_stats_provider.dart';
import 'package:dopamine_war/features/interception/presentation/screens/interception_screen.dart';
import 'package:dopamine_war/features/settings/presentation/screens/settings_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);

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

  Widget _buildContent(BuildContext context, DashboardStats stats) {
    final weekNumber = ((DateTime.now().difference(
                  DateTime(DateTime.now().year, 1, 1)).inDays) / 7)
              .ceil();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Top bar
          Row(
            children: [
              Text(
                'SYSTEM_STATUS',
                style: AppTypography.sectionLabel.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 12),
              const StatusBadge(label: 'ONLINE'),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded,
                    color: AppColors.textSecondary, size: 22),
                onPressed: () {},
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingsScreen()),
                  );
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundElevated,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.person_outline_rounded,
                      color: AppColors.textSecondary, size: 18),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Identity Integrity Score
          CyberCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IDENTITY_INTEGRITY',
                  style: AppTypography.sectionLabel,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      stats.identityScore.toString(),
                      style: AppTypography.scoreDisplay,
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text('/1000', style: AppTypography.scoreSuffix),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '+${stats.pointsToday}pts SINCE LAST SYNC',
                  style: AppTypography.codeBadge.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 3 stat cards in a row
          Row(
            children: [
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(14),
                  child: StatTile(
                    value: stats.resistancesCount.toString().padLeft(2, '0'),
                    label: 'RESISTANCES',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(14),
                  child: StatTile(
                    value: '${stats.timeSavedMinutes}m',
                    label: 'SAVED',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CyberCard(
                  padding: const EdgeInsets.all(14),
                  child: StatTile(
                    value: stats.streakDays.toString().padLeft(2, '0'),
                    label: 'STREAK',
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Recent Interceptions
          SectionHeader(
            title: 'RECENT_INTERCEPTIONS',
            actionLabel: 'VIEW ALL',
            onAction: () {},
          ),
          CyberCard(
            padding: EdgeInsets.zero,
            child: stats.recentInterceptions.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        'NO_DATA_AVAILABLE',
                        style: AppTypography.codeBadge,
                      ),
                    ),
                  )
                : Column(
                    children: stats.recentInterceptions
                        .map((e) => InterceptionListItem(event: e))
                        .toList(),
                  ),
          ),

          const SizedBox(height: 24),

          // Protocol Adherence
          SectionHeader(
            title: 'PROTOCOL_ADHERENCE',
            subtitle: 'WEEK_$weekNumber',
          ),
          CyberCard(
            child: WeeklyBarChart(
              data: stats.weeklyData,
              highlightDay: DateTime.now().weekday,
            ),
          ),

          const SizedBox(height: 16),

          // Weekly Target
          CyberCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('WEEKLY_TARGET', style: AppTypography.sectionLabel),
                    Text(
                      '${(stats.weeklyTargetPercent * 100).toInt()}%',
                      style: AppTypography.codeBadge.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                CyberProgressBar(progress: stats.weeklyTargetPercent),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Simulate button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const InterceptionScreen()),
                );
              },
              child: const Text('SIMULATE_IMPULSE'),
            ),
          ),

          const SizedBox(height: 8),
          const SystemFooter(message: 'SYSTEM: ALL PROTOCOLS ACTIVE'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
