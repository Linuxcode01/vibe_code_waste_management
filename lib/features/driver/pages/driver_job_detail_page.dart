import 'package:flutter/material.dart';

class DriverJobDetailPage extends StatelessWidget {
  const DriverJobDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Job Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(height: 150, color: Colors.grey.shade300),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Upload After Cleaning Photo"),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Mark Completed"),
            ),
          ],
        ),
      ),
    );
  }
}
