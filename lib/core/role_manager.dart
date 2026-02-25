import 'package:flutter/material.dart';

enum AppRole { user, driver }

class RoleManager extends ChangeNotifier {
  AppRole _role = AppRole.user;

  AppRole get role => _role;

  void switchRole(AppRole newRole) {
    _role = newRole;
    notifyListeners();
  }
}
