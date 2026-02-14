import 'package:hive/hive.dart';
import 'package:dopamine_war/core/constants/storage_keys.dart';
import 'package:dopamine_war/features/settings/data/models/app_settings_model.dart';

class SettingsLocalDataSource {
  Future<AppSettingsModel?> getSettings() async {
    final box = await Hive.openBox<AppSettingsModel>(StorageKeys.settingsBox);
    return box.get(StorageKeys.appSettingsKey);
  }

  Future<void> saveSettings(AppSettingsModel settings) async {
    final box = await Hive.openBox<AppSettingsModel>(StorageKeys.settingsBox);
    await box.put(StorageKeys.appSettingsKey, settings);
  }
}
