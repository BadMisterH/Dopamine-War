import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum AppLanguage {
  english('en'),
  french('fr');

  final String code;
  const AppLanguage(this.code);

  static AppLanguage fromCode(String code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }

  Locale get locale => Locale(code);
}

class AppSettings extends Equatable {
  final AppLanguage language;
  final bool notificationsEnabled;
  final bool soundEnabled;

  const AppSettings({
    required this.language,
    required this.notificationsEnabled,
    required this.soundEnabled,
  });

  factory AppSettings.defaults() {
    return const AppSettings(
      language: AppLanguage.english,
      notificationsEnabled: true,
      soundEnabled: true,
    );
  }

  AppSettings copyWith({
    AppLanguage? language,
    bool? notificationsEnabled,
    bool? soundEnabled,
  }) {
    return AppSettings(
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      soundEnabled: soundEnabled ?? this.soundEnabled,
    );
  }

  @override
  List<Object?> get props => [language, notificationsEnabled, soundEnabled];
}
