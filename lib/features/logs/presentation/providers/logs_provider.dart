import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/features/interception/presentation/providers/interception_state_provider.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';

final logsProvider = FutureProvider<List<InterceptionEvent>>((ref) async {
  final repo = ref.watch(interceptionRepositoryProvider);
  return repo.getRecentInterceptions(limit: 100);
});
