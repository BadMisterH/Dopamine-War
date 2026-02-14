import 'package:hive/hive.dart';
import 'package:dopamine_war/features/settings/domain/entities/app_settings.dart';

part 'app_settings_model.g.dart';

@HiveType(typeId: 3)
class AppSettingsModel extends HiveObject {
  @HiveField(0)
  final String languageCode;

  @HiveField(1)
  final bool notificationsEnabled;

  @HiveField(2)
  final bool soundEnabled;

  AppSettingsModel({
    required this.languageCode,
    required this.notificationsEnabled,
    required this.soundEnabled,
  });

  factory AppSettingsModel.fromEntity(AppSettings settings) {
    return AppSettingsModel(
      languageCode: settings.language.code,
      notificationsEnabled: settings.notificationsEnabled,
      soundEnabled: settings.soundEnabled,
    );
  }

  AppSettings toEntity() {
    return AppSettings(
      language: AppLanguage.fromCode(languageCode),
      notificationsEnabled: notificationsEnabled,
      soundEnabled: soundEnabled,
    );
  }
}
