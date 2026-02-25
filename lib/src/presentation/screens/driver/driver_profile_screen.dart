import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/app_session.dart';
import '../../providers/app_providers.dart';

class DriverProfileScreen extends ConsumerStatefulWidget {
  const DriverProfileScreen({super.key});

  @override
  ConsumerState<DriverProfileScreen> createState() =>
      _DriverProfileScreenState();
}

class _DriverProfileScreenState extends ConsumerState<DriverProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _vehicleNumberController;
  late final TextEditingController _vehicleTypeController;

  @override
  void initState() {
    super.initState();
    final driver = ref.read(driverProfileProvider);
    _nameController = TextEditingController(text: driver.name);
    _phoneController = TextEditingController(text: driver.phone);
    _vehicleNumberController = TextEditingController(
      text: driver.vehicleNumber,
    );
    _vehicleTypeController = TextEditingController(text: driver.vehicleType);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _vehicleNumberController.dispose();
    _vehicleTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(appSessionProvider);
    final driver = ref.watch(driverProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Driver Profile')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: NetworkImage(driver.avatarUrl),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Driver Name',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _phoneController,
                      decoration: const InputDecoration(labelText: 'Phone'),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _vehicleNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Vehicle Number',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _vehicleTypeController,
                      decoration: const InputDecoration(
                        labelText: 'Vehicle Type',
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton(
                      onPressed: () {
                        ref
                            .read(driverProfileProvider.notifier)
                            .state = driver.copyWith(
                          name: _nameController.text.trim(),
                          phone: _phoneController.text.trim(),
                          vehicleNumber: _vehicleNumberController.text.trim(),
                          vehicleType: _vehicleTypeController.text.trim(),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Driver profile saved.'),
                          ),
                        );
                      },
                      child: const Text('Save Changes'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: SwitchListTile(
                value: session.themeMode == ThemeMode.dark,
                title: const Text('Dark Mode'),
                subtitle: const Text('Toggle light and dark appearance'),
                onChanged: (value) {
                  ref
                      .read(appSessionProvider.notifier)
                      .setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
                },
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                title: const Text('Language'),
                subtitle: const Text('Choose preferred app language'),
                trailing: DropdownButton<AppLanguage>(
                  value: session.language,
                  underline: const SizedBox.shrink(),
                  items: const [
                    DropdownMenuItem(
                      value: AppLanguage.english,
                      child: Text('English'),
                    ),
                    DropdownMenuItem(
                      value: AppLanguage.hindi,
                      child: Text('Hindi'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    ref.read(appSessionProvider.notifier).setLanguage(value);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () {
                ref.read(appSessionProvider.notifier).logout();
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
