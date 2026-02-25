import 'dart:async';

import 'package:flutter/material.dart';

import '../../domain/entities/app_session.dart';
import '../../domain/repositories/auth_repository.dart';

class InMemoryAuthRepository implements AuthRepository {
  final StreamController<AppSession> _controller =
      StreamController<AppSession>.broadcast();

  AppSession _session;

  InMemoryAuthRepository({AppSession initialSession = AppSession.initial})
    : _session = initialSession;

  @override
  Stream<AppSession> watchSession() async* {
    yield _session;
    yield* _controller.stream;
  }

  @override
  Future<void> updateRole(AppRole? role) async {
    _session = _session.copyWith(role: role, clearRole: role == null);
    _controller.add(_session);
  }

  @override
  Future<void> updateThemeMode(ThemeMode themeMode) async {
    _session = _session.copyWith(themeMode: themeMode);
    _controller.add(_session);
  }

  @override
  Future<void> updateLanguage(AppLanguage language) async {
    _session = _session.copyWith(language: language);
    _controller.add(_session);
  }

  @override
  Future<void> signOut() async {
    _session = _session.copyWith(clearRole: true);
    _controller.add(_session);
  }

  void dispose() {
    _controller.close();
  }
}
