import 'package:flutter/material.dart';

class DriverHomePage extends StatelessWidget {
  const DriverHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Driver Dashboard")),

      body: Stack(
        children: [
          // MAP PLACEHOLDER
          Container(
            color: Colors.grey.shade300,
            child: const Center(
              child: Text(
                "Live Driver Location Map\n(STEP 15)",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),

          // INCOMING REQUEST POPUP (Dummy)
          // Positioned(
          //   bottom: 20,
          //   left: 16,
          //   right: 16,
          //   child: _IncomingRequestCard(),
          // ),
        ],
      ),
    );
  }
}
