import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/app_session.dart';
import '../presentation/providers/app_providers.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/driver/driver_shell_screen.dart';
import '../presentation/screens/user/user_shell_screen.dart';
import 'theme/app_theme.dart';

class WasteManagementApp extends ConsumerWidget {
  const WasteManagementApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(appSessionProvider);

    return MaterialApp(
      title: 'Waste Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: session.themeMode,
      home: switch (session.role) {
        AppRole.user => const UserShellScreen(),
        AppRole.driver => const DriverShellScreen(),
        null => const LoginScreen(),
      },
    );
  }
}
