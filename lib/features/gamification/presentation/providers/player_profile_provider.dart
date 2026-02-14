import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:dopamine_war/features/gamification/domain/entities/player_profile.dart';
import 'package:dopamine_war/features/gamification/domain/entities/xp_transaction.dart';
import 'package:dopamine_war/features/gamification/domain/repositories/gamification_repository.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/calculate_xp_gain.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/update_stability.dart';
import 'package:dopamine_war/features/gamification/domain/usecases/check_level_progression.dart';
import 'package:dopamine_war/features/gamification/data/datasources/gamification_local_datasource.dart';
import 'package:dopamine_war/features/gamification/data/repositories/gamification_repository_impl.dart';

final gamificationRepositoryProvider = Provider<GamificationRepository>((ref) {
  return GamificationRepositoryImpl(GamificationLocalDataSource());
});

final calculateXpGainProvider = Provider((ref) => CalculateXpGain());
final updateStabilityProvider = Provider((ref) => UpdateStability());
final checkLevelProgressionProvider = Provider((ref) => CheckLevelProgression());

class PlayerProfileNotifier extends StateNotifier<AsyncValue<PlayerProfile>> {
  final GamificationRepository _repository;
  final CalculateXpGain _calculateXpGain;
  final UpdateStability _updateStability;
  final CheckLevelProgression _checkLevelProgression;

  PlayerProfileNotifier(
    this._repository,
    this._calculateXpGain,
    this._updateStability,
    this._checkLevelProgression,
  ) : super(const AsyncValue.loading()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = const AsyncValue.loading();
    try {
      final profile = await _repository.getPlayerProfile();
      state = AsyncValue.data(profile);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> processUserChoice({
    required UserChoice choice,
    String? reason,
  }) async {
    final currentProfile = state.valueOrNull;
    if (currentProfile == null) return;

    final xpGain = _calculateXpGain.execute(
      choice: choice,
      consecutiveResists: currentProfile.consecutiveResists,
      isNighttime: _isNighttime(),
    );

    final newStability = _updateStability.execute(
      currentStability: currentProfile.stability,
      choice: choice,
    );

    final newTotalXp = (currentProfile.totalXp + xpGain).clamp(0, 999999);
    final newLevel = _checkLevelProgression.execute(newTotalXp);

    final newConsecutiveResists = choice == UserChoice.continueAnyway
        ? 0
        : currentProfile.consecutiveResists + 1;

    final newConsecutiveFailures = choice == UserChoice.continueAnyway
        ? currentProfile.consecutiveFailures + 1
        : 0;

    final newTotalResists = choice != UserChoice.continueAnyway
        ? currentProfile.totalResists + 1
        : currentProfile.totalResists;

    final newTotalFailures = choice == UserChoice.continueAnyway
        ? currentProfile.totalFailures + 1
        : currentProfile.totalFailures;

    final updatedProfile = currentProfile.copyWith(
      totalXp: newTotalXp,
      currentLevel: newLevel,
      stability: newStability,
      consecutiveResists: newConsecutiveResists,
      consecutiveFailures: newConsecutiveFailures,
      totalResists: newTotalResists,
      totalFailures: newTotalFailures,
      lastUpdatedAt: DateTime.now(),
    );

    final transaction = XpTransaction(
      id: const Uuid().v4(),
      xpChange: xpGain,
      type: _mapChoiceToTransactionType(choice),
      reason: reason,
      timestamp: DateTime.now(),
    );

    await _repository.savePlayerProfile(updatedProfile);
    await _repository.addXpTransaction(transaction);

    state = AsyncValue.data(updatedProfile);
  }

  bool _isNighttime() {
    final hour = DateTime.now().hour;
    return hour >= 22 || hour <= 6;
  }

  TransactionType _mapChoiceToTransactionType(UserChoice choice) {
    switch (choice) {
      case UserChoice.resist:
        return TransactionType.resist;
      case UserChoice.replace:
        return TransactionType.replace;
      case UserChoice.continueAnyway:
        return TransactionType.continueAnyway;
    }
  }

  Future<void> resetProfile() async {
    await _repository.resetProfile();
    await loadProfile();
  }
}

final playerProfileProvider =
    StateNotifierProvider<PlayerProfileNotifier, AsyncValue<PlayerProfile>>((ref) {
  return PlayerProfileNotifier(
    ref.watch(gamificationRepositoryProvider),
    ref.watch(calculateXpGainProvider),
    ref.watch(updateStabilityProvider),
    ref.watch(checkLevelProgressionProvider),
  );
});
