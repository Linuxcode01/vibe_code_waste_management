import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/theme_provider.dart';

class ThemeSettingsPage extends StatelessWidget {
  const ThemeSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Appearance")),
      body: ListTile(
        leading: Icon(
          themeProvider.isDark ? Icons.dark_mode : Icons.light_mode,
        ),
        title: const Text("Dark Mode"),
        trailing: Switch(
          value: themeProvider.isDark,
          onChanged: (value) {
            themeProvider.toggleTheme(value);
          },
        ),
      ),
    );
  }
}
