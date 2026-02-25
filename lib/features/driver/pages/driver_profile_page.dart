import 'package:flutter/material.dart';

class DriverProfilePage extends StatelessWidget {
  const DriverProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: InputDecoration(labelText: "Name")),
            TextField(decoration: InputDecoration(labelText: "Phone")),
            SwitchListTile(
              title: const Text("Dark Mode"),
              value: false,
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
  }
}
