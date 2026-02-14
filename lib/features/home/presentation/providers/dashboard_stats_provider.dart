import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/features/gamification/presentation/providers/player_profile_provider.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_state_provider.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

class DashboardStats {
  final int identityScore;
  final int pointsToday;
  final int resistancesCount;
  final int timeSavedMinutes;
  final int streakDays;
  final List<InterceptionEvent> recentInterceptions;
  final Map<int, int> weeklyData;
  final double weeklyTargetPercent;

  const DashboardStats({
    required this.identityScore,
    required this.pointsToday,
    required this.resistancesCount,
    required this.timeSavedMinutes,
    required this.streakDays,
    required this.recentInterceptions,
    required this.weeklyData,
    required this.weeklyTargetPercent,
  });

  factory DashboardStats.empty() => const DashboardStats(
        identityScore: 0,
        pointsToday: 0,
        resistancesCount: 0,
        timeSavedMinutes: 0,
        streakDays: 0,
        recentInterceptions: [],
        weeklyData: {},
        weeklyTargetPercent: 0.0,
      );
}

final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final profileAsync = ref.watch(playerProfileProvider);
  final interceptionRepo = ref.watch(interceptionRepositoryProvider);
  final gamificationRepo = ref.watch(gamificationRepositoryProvider);

  final profile = profileAsync.valueOrNull;
  if (profile == null) return DashboardStats.empty();

  final recentInterceptions = await interceptionRepo.getRecentInterceptions(limit: 5);
  final recentTransactions = await gamificationRepo.getRecentTransactions(limit: 50);

  // Points today: sum of XP from today's transactions
  final now = DateTime.now();
  final pointsToday = recentTransactions
      .where((t) =>
          t.timestamp.year == now.year &&
          t.timestamp.month == now.month &&
          t.timestamp.day == now.day)
      .fold<int>(0, (sum, t) => sum + t.xpChange);

  // Weekly data: group interceptions by weekday (last 7 days)
  final weekAgo = now.subtract(const Duration(days: 7));
  final allRecent = await interceptionRepo.getRecentInterceptions(limit: 200);
  final weeklyInterceptions = allRecent.where(
    (e) => e.timestamp.isAfter(weekAgo),
  );

  final weeklyData = <int, int>{};
  for (final event in weeklyInterceptions) {
    if (event.userChoice != UserChoice.continueAnyway) {
      final day = event.timestamp.weekday;
      weeklyData[day] = (weeklyData[day] ?? 0) + 1;
    }
  }

  // Weekly target: resists / total this week
  final weekResists = weeklyInterceptions
      .where((e) => e.userChoice != UserChoice.continueAnyway)
      .length;
  final weekTotal = weeklyInterceptions.length;
  final weeklyTargetPercent = weekTotal > 0 ? weekResists / weekTotal : 0.0;

  return DashboardStats(
    identityScore: profile.totalXp.clamp(0, 1000),
    pointsToday: pointsToday,
    resistancesCount: profile.totalResists,
    timeSavedMinutes: profile.totalResists * 3,
    streakDays: profile.consecutiveResists,
    recentInterceptions: recentInterceptions,
    weeklyData: weeklyData,
    weeklyTargetPercent: weeklyTargetPercent,
  );
});
