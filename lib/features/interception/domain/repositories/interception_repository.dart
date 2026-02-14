import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';

abstract class InterceptionRepository {
  Future<void> recordInterception(InterceptionEvent event);
  Future<List<InterceptionEvent>> getRecentInterceptions({int limit = 20});
  Future<List<InterceptionEvent>> getTodayInterceptions();
  Future<Map<String, int>> getInterceptionStats();
}
