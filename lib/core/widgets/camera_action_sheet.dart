import 'package:flutter/material.dart';

class CameraActionSheet extends StatelessWidget {
  final VoidCallback onCapture;

  const CameraActionSheet({super.key, required this.onCapture});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("Capture Waste Photo"),
            onTap: () {
              Navigator.pop(context);
              onCapture();
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
