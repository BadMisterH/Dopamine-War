import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/features/settings/domain/entities/app_settings.dart';
import 'package:dopamine_war/features/settings/domain/repositories/settings_repository.dart';
import 'package:dopamine_war/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:dopamine_war/features/settings/data/repositories/settings_repository_impl.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(SettingsLocalDataSource());
});

class SettingsNotifier extends StateNotifier<AsyncValue<AppSettings>> {
  final SettingsRepository _repository;

  SettingsNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    state = const AsyncValue.loading();
    try {
      final settings = await _repository.getSettings();
      state = AsyncValue.data(settings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> updateLanguage(AppLanguage language) async {
    final currentSettings = state.valueOrNull;
    if (currentSettings == null) return;

    final updatedSettings = currentSettings.copyWith(language: language);
    state = AsyncValue.data(updatedSettings);

    try {
      await _repository.saveSettings(updatedSettings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleNotifications() async {
    final currentSettings = state.valueOrNull;
    if (currentSettings == null) return;

    final updatedSettings = currentSettings.copyWith(
      notificationsEnabled: !currentSettings.notificationsEnabled,
    );
    state = AsyncValue.data(updatedSettings);

    try {
      await _repository.saveSettings(updatedSettings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> toggleSound() async {
    final currentSettings = state.valueOrNull;
    if (currentSettings == null) return;

    final updatedSettings = currentSettings.copyWith(
      soundEnabled: !currentSettings.soundEnabled,
    );
    state = AsyncValue.data(updatedSettings);

    try {
      await _repository.saveSettings(updatedSettings);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AsyncValue<AppSettings>>((ref) {
  return SettingsNotifier(ref.watch(settingsRepositoryProvider));
});

// Convenience provider for locale
final localeProvider = Provider<Locale>((ref) {
  final settingsAsync = ref.watch(settingsProvider);
  return settingsAsync.maybeWhen(
    data: (settings) => settings.language.locale,
    orElse: () => const Locale('en'),
  );
});
