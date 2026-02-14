import 'package:dopamine_war/features/settings/domain/entities/app_settings.dart';
import 'package:dopamine_war/features/settings/domain/repositories/settings_repository.dart';
import 'package:dopamine_war/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:dopamine_war/features/settings/data/models/app_settings_model.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource localDataSource;

  SettingsRepositoryImpl(this.localDataSource);

  @override
  Future<AppSettings> getSettings() async {
    final model = await localDataSource.getSettings();
    return model?.toEntity() ?? AppSettings.defaults();
  }

  @override
  Future<void> saveSettings(AppSettings settings) async {
    final model = AppSettingsModel.fromEntity(settings);
    await localDataSource.saveSettings(model);
  }

  @override
  Future<void> updateLanguage(AppLanguage language) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(language: language);
    await saveSettings(updatedSettings);
  }
}
