import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/location_provider.dart';

class LocationEditPage extends ConsumerWidget {
  const LocationEditPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = ref.watch(locationProvider);
    final controller = TextEditingController(text: location?.address ?? '');

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Location")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Pickup Address",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(locationProvider.notifier)
                    .updateAddress(controller.text);
                Navigator.pop(context);
              },
              child: const Text("Save Location"),
            ),
          ],
        ),
      ),
    );
  }
}
