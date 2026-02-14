import 'package:hive/hive.dart';
import 'package:dopamine_war/features/interception/data/models/interception_event_model.dart';

class InterceptionLocalDataSource {
  static const String _boxName = 'interception_events_box';

  Future<void> saveInterception(InterceptionEventModel event) async {
    final box = await Hive.openBox<InterceptionEventModel>(_boxName);
    await box.add(event);
  }

  Future<List<InterceptionEventModel>> getRecentInterceptions({int limit = 20}) async {
    final box = await Hive.openBox<InterceptionEventModel>(_boxName);
    final events = box.values.toList();
    events.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return events.take(limit).toList();
  }

  Future<List<InterceptionEventModel>> getTodayInterceptions() async {
    final box = await Hive.openBox<InterceptionEventModel>(_boxName);
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    return box.values.where((event) => event.timestamp.isAfter(todayStart)).toList();
  }

  Future<void> clearAll() async {
    final box = await Hive.openBox<InterceptionEventModel>(_boxName);
    await box.clear();
  }
}
