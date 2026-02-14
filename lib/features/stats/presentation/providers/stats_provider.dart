import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/features/gamification/presentation/providers/player_profile_provider.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_state_provider.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';
import 'package:dopamine_war/features/stats/domain/entities/achievement.dart';
import 'package:dopamine_war/core/constants/achievements.dart';

class StatsData {
  final double weeklyAdherence;
  final Map<int, int> weeklyBarData;
  final int timeReclaimedMinutes;
  final int timeTodayReclaimedMinutes;
  final double resistanceRate;
  final int peakStreak;
  final int identityScore;
  final List<InterceptionEvent> last30;
  final List<UnlockedAchievement> achievements;

  const StatsData({
    required this.weeklyAdherence,
    required this.weeklyBarData,
    required this.timeReclaimedMinutes,
    required this.timeTodayReclaimedMinutes,
    required this.resistanceRate,
    required this.peakStreak,
    required this.identityScore,
    required this.last30,
    required this.achievements,
  });

  factory StatsData.empty() => const StatsData(
        weeklyAdherence: 0.0,
        weeklyBarData: {},
        timeReclaimedMinutes: 0,
        timeTodayReclaimedMinutes: 0,
        resistanceRate: 0.0,
        peakStreak: 0,
        identityScore: 0,
        last30: [],
        achievements: [],
      );
}

final statsDataProvider = FutureProvider<StatsData>((ref) async {
  final profileAsync = ref.watch(playerProfileProvider);
  final interceptionRepo = ref.watch(interceptionRepositoryProvider);

  final profile = profileAsync.valueOrNull;
  if (profile == null) return StatsData.empty();

  final allEvents = await interceptionRepo.getRecentInterceptions(limit: 200);
  final last30 = allEvents.take(30).toList();

  // Weekly data
  final now = DateTime.now();
  final weekAgo = now.subtract(const Duration(days: 7));
  final weekEvents = allEvents.where((e) => e.timestamp.isAfter(weekAgo));

  final weeklyBarData = <int, int>{};
  for (final event in weekEvents) {
    if (event.userChoice != UserChoice.continueAnyway) {
      final day = event.timestamp.weekday;
      weeklyBarData[day] = (weeklyBarData[day] ?? 0) + 1;
    }
  }

  final weekResists = weekEvents
      .where((e) => e.userChoice != UserChoice.continueAnyway)
      .length;
  final weekTotal = weekEvents.length;
  final weeklyAdherence = weekTotal > 0 ? weekResists / weekTotal : 0.0;

  // Today's reclaimed time
  final todayEvents = allEvents.where((e) =>
      e.timestamp.year == now.year &&
      e.timestamp.month == now.month &&
      e.timestamp.day == now.day);
  final todayResists = todayEvents
      .where((e) => e.userChoice != UserChoice.continueAnyway)
      .length;

  // Resistance rate (all time)
  final totalEvents = profile.totalResists + profile.totalFailures;
  final resistanceRate =
      totalEvents > 0 ? profile.totalResists / totalEvents : 0.0;

  // Achievements
  final context = AchievementContext(
    totalResists: profile.totalResists,
    totalXp: profile.totalXp,
    consecutiveResists: profile.consecutiveResists,
    streakDays: profile.consecutiveResists,
    stability: profile.stability,
    totalInterceptions: totalEvents,
  );

  final achievements = AppAchievements.all
      .map((a) => UnlockedAchievement(
            achievement: a,
            isUnlocked: a.isUnlockedWith(context),
          ))
      .toList();

  return StatsData(
    weeklyAdherence: weeklyAdherence,
    weeklyBarData: weeklyBarData,
    timeReclaimedMinutes: profile.totalResists * 3,
    timeTodayReclaimedMinutes: todayResists * 3,
    resistanceRate: resistanceRate,
    peakStreak: profile.consecutiveResists,
    identityScore: profile.totalXp.clamp(0, 1000),
    last30: last30,
    achievements: achievements,
  );
});
