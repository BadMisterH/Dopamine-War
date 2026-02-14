import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReflectionTimerNotifier extends StateNotifier<Duration> {
  Timer? _timer;

  ReflectionTimerNotifier() : super(Duration.zero);

  void start() {
    _timer?.cancel();
    state = Duration.zero;

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      state = Duration(milliseconds: state.inMilliseconds + 100);
    });
  }

  void stop() {
    _timer?.cancel();
  }

  void reset() {
    _timer?.cancel();
    state = Duration.zero;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final reflectionTimerProvider =
    StateNotifierProvider<ReflectionTimerNotifier, Duration>((ref) {
  return ReflectionTimerNotifier();
});
