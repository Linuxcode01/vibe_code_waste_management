import 'package:flutter/material.dart';

class FakeMapView extends StatelessWidget {
  final Widget? overlay;

  const FakeMapView({super.key, this.overlay});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.grey.shade300,
          child: const Center(
            child: Text(
              "MAP VIEW",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ),
        ),
        // ignore: use_null_aware_elements
        if (overlay != null) overlay!,
      ],
    );
  }
}
