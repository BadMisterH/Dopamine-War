import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_state_provider.dart';

class InterceptionScreenStats {
  final int opensToday;
  final int estimatedCostMinutes;
  final Duration timeSinceLastUse;

  const InterceptionScreenStats({
    required this.opensToday,
    required this.estimatedCostMinutes,
    required this.timeSinceLastUse,
  });

  factory InterceptionScreenStats.empty() => const InterceptionScreenStats(
        opensToday: 0,
        estimatedCostMinutes: 0,
        timeSinceLastUse: Duration.zero,
      );
}

final interceptionScreenStatsProvider =
    FutureProvider<InterceptionScreenStats>((ref) async {
  final repo = ref.watch(interceptionRepositoryProvider);

  final todayEvents = await repo.getTodayInterceptions();
  final recentEvents = await repo.getRecentInterceptions(limit: 1);

  final timeSinceLastUse = recentEvents.isNotEmpty
      ? DateTime.now().difference(recentEvents.first.timestamp)
      : Duration.zero;

  return InterceptionScreenStats(
    opensToday: todayEvents.length,
    estimatedCostMinutes: todayEvents.length * 3,
    timeSinceLastUse: timeSinceLastUse,
  );
});
