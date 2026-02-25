import 'dart:io';

import 'package:flutter/material.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../services/camera_service.dart';

class CaptureWastePage extends StatefulWidget {
  const CaptureWastePage({super.key});

  @override
  State<CaptureWastePage> createState() => _CaptureWastePageState();
}

class _CaptureWastePageState extends State<CaptureWastePage> {
  File? _image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Report Waste")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE PREVIEW
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade300,
                image: _image != null
                    ? DecorationImage(
                        image: FileImage(_image!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: _image == null
                  ? const Center(child: Icon(Icons.camera_alt, size: 64))
                  : null,
            ),

            const SizedBox(height: 12),

            Center(
              child: TextButton.icon(
                onPressed: () async {
                  final photo = await CameraService.captureImage();
                  if (photo != null) {
                    setState(() {
                      _image = photo;
                    });
                  }
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text("Retake Photo"),
              ),
            ),

            const SizedBox(height: 24),

            // LOCATION SECTION
            Text(
              "Pickup Location",
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            TextFormField(
              initialValue: "Huzurganj, Lucknow (Auto detected)",
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.location_on),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    // STEP 13: location picker
                  },
                ),
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // INSTRUCTIONS
            Text(
              "Instructions (optional)",
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 8),

            TextFormField(
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Any notes for the driver...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 32),

            // SUBMIT BUTTON
            PrimaryButton(
              text: "Submit Pickup Request",
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Request submitted (dummy)")),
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
