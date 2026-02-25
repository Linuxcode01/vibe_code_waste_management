import 'package:flutter/material.dart';

import '../entities/app_session.dart';

abstract class AuthRepository {
  Stream<AppSession> watchSession();

  Future<void> updateRole(AppRole? role);

  Future<void> updateThemeMode(ThemeMode themeMode);

  Future<void> updateLanguage(AppLanguage language);

  Future<void> signOut();
}
