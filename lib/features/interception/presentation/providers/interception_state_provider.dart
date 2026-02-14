import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:dopamine_war/features/interception/domain/entities/interception_event.dart';
import 'package:dopamine_war/features/interception/domain/repositories/interception_repository.dart';
import 'package:dopamine_war/features/interception/data/datasources/interception_local_datasource.dart';
import 'package:dopamine_war/features/interception/data/repositories/interception_repository_impl.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';

final interceptionRepositoryProvider = Provider<InterceptionRepository>((ref) {
  return InterceptionRepositoryImpl(InterceptionLocalDataSource());
});

class InterceptionState {
  final String appPackageName;
  final String appName;
  final String reflectionText;
  final Duration elapsedTime;
  final bool canSubmit;

  const InterceptionState({
    this.appPackageName = 'com.example.app',
    this.appName = 'Simulated App',
    this.reflectionText = '',
    this.elapsedTime = Duration.zero,
    this.canSubmit = false,
  });

  InterceptionState copyWith({
    String? appPackageName,
    String? appName,
    String? reflectionText,
    Duration? elapsedTime,
    bool? canSubmit,
  }) {
    return InterceptionState(
      appPackageName: appPackageName ?? this.appPackageName,
      appName: appName ?? this.appName,
      reflectionText: reflectionText ?? this.reflectionText,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      canSubmit: canSubmit ?? this.canSubmit,
    );
  }
}

class InterceptionStateNotifier extends StateNotifier<InterceptionState> {
  final InterceptionRepository _repository;

  InterceptionStateNotifier(this._repository) : super(const InterceptionState());

  void updateReflectionText(String text) {
    state = state.copyWith(reflectionText: text);
    _checkCanSubmit();
  }

  void updateElapsedTime(Duration elapsed) {
    state = state.copyWith(elapsedTime: elapsed);
    _checkCanSubmit();
  }

  void _checkCanSubmit() {
    final hasEnoughText = state.reflectionText.trim().length >= 10;
    final hasEnoughTime = state.elapsedTime.inSeconds >= 10;
    state = state.copyWith(canSubmit: hasEnoughText && hasEnoughTime);
  }

  Future<InterceptionEvent> recordChoice({
    required UserChoice choice,
    required int xpGained,
  }) async {
    final event = InterceptionEvent(
      id: const Uuid().v4(),
      appPackageName: state.appPackageName,
      appName: state.appName,
      reflectionText: state.reflectionText,
      userChoice: choice,
      xpGained: xpGained,
      timestamp: DateTime.now(),
      reflectionDuration: state.elapsedTime,
    );

    await _repository.recordInterception(event);
    return event;
  }

  void reset() {
    state = const InterceptionState();
  }
}

final interceptionStateProvider =
    StateNotifierProvider<InterceptionStateNotifier, InterceptionState>((ref) {
  return InterceptionStateNotifier(ref.watch(interceptionRepositoryProvider));
});
