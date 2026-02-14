import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/interception/domain/repositories/interception_repository.dart';
import 'package:dopamine_war/features/interception/data/datasources/interception_local_datasource.dart';
import 'package:dopamine_war/features/interception/data/models/interception_event_model.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

class InterceptionRepositoryImpl implements InterceptionRepository {
  final InterceptionLocalDataSource localDataSource;

  InterceptionRepositoryImpl(this.localDataSource);

  @override
  Future<void> recordInterception(InterceptionEvent event) async {
    final model = InterceptionEventModel.fromEntity(event);
    await localDataSource.saveInterception(model);
  }

  @override
  Future<List<InterceptionEvent>> getRecentInterceptions({int limit = 20}) async {
    final models = await localDataSource.getRecentInterceptions(limit: limit);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<InterceptionEvent>> getTodayInterceptions() async {
    final models = await localDataSource.getTodayInterceptions();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, int>> getInterceptionStats() async {
    final events = await getRecentInterceptions(limit: 1000);

    int resists = 0;
    int failures = 0;
    int replaces = 0;

    for (var event in events) {
      switch (event.userChoice) {
        case UserChoice.resist:
          resists++;
          break;
        case UserChoice.replace:
          replaces++;
          break;
        case UserChoice.continueAnyway:
          failures++;
          break;
      }
    }

    return {
      'resists': resists,
      'replaces': replaces,
      'failures': failures,
      'total': events.length,
    };
  }
}
