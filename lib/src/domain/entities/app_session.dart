import 'package:flutter/material.dart';

enum AppRole { user, driver }

enum AppLanguage { english, hindi }

class AppSession {
  const AppSession({
    required this.role,
    required this.themeMode,
    required this.language,
  });

  final AppRole? role;
  final ThemeMode themeMode;
  final AppLanguage language;

  AppSession copyWith({
    AppRole? role,
    bool clearRole = false,
    ThemeMode? themeMode,
    AppLanguage? language,
  }) {
    return AppSession(
      role: clearRole ? null : (role ?? this.role),
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }

  static const initial = AppSession(
    role: null,
    themeMode: ThemeMode.light,
    language: AppLanguage.english,
  );
}
