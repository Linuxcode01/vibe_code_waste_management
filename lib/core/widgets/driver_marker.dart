import 'package:flutter/material.dart';

class DriverMarker extends StatelessWidget {
  const DriverMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(seconds: 2),
      top: 180,
      left: 190,
      child: const DriverMarker(),
    );
  }
}
