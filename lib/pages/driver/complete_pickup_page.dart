import 'package:flutter/material.dart';
import '../../widgets/buttons/primary_button.dart';

class CompletePickupPage extends StatelessWidget {
  const CompletePickupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Complete Pickup")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // INFO
            const Text(
              "Upload Cleanup Proof",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              "Take a clear photo after cleaning the waste.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // IMAGE PREVIEW PLACEHOLDER
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.camera_alt, size: 64, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: TextButton.icon(
                onPressed: () {
                  // STEP 18: real camera integration
                },
                icon: const Icon(Icons.camera),
                label: const Text("Take Photo"),
              ),
            ),

            const SizedBox(height: 24),

            // NOTES
            const Text(
              "Driver Notes (optional)",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            TextFormField(
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Any issue faced or details...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 32),

            // COMPLETE BUTTON
            PrimaryButton(
              text: "Mark Pickup as Completed",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pickup marked as completed")),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
