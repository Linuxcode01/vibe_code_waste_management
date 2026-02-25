import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/app_session.dart';
import '../../domain/repositories/auth_repository.dart';

class AppSessionController extends StateNotifier<AppSession> {
  AppSessionController(this._authRepository) : super(AppSession.initial) {
    _subscription = _authRepository.watchSession().listen((session) {
      state = session;
    });
  }

  final AuthRepository _authRepository;
  late final StreamSubscription<AppSession> _subscription;

  Future<void> switchRole(AppRole role) {
    return _authRepository.updateRole(role);
  }

  Future<void> logout() {
    return _authRepository.signOut();
  }

  Future<void> setThemeMode(ThemeMode mode) {
    return _authRepository.updateThemeMode(mode);
  }

  Future<void> setLanguage(AppLanguage language) {
    return _authRepository.updateLanguage(language);
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
