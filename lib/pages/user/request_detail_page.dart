import 'package:flutter/material.dart';
import '../../widgets/cards/driver_info_card.dart';
import '../../widgets/common/status_chip.dart';

class RequestDetailPage extends StatelessWidget {
  const RequestDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Request Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATUS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Pickup Status",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                StatusChip(status: "Accepted"),
              ],
            ),

            const SizedBox(height: 20),

            // LOCATION
            const Text(
              "Pickup Location",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            const Text("Huzurganj, Lucknow"),

            const SizedBox(height: 24),

            // MAP PLACEHOLDER
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Live Driver Location Map\n(STEP 15)",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // DRIVER INFO
            const Text(
              "Assigned Driver",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            const DriverInfoCard(
              name: "Ramesh Kumar",
              vehicleNumber: "UP32 AB 1234",
              distanceKm: 2.4,
            ),

            const SizedBox(height: 24),

            // CLEANUP PROOF
            const Text(
              "Cleanup Proof",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Photo will appear after cleanup",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
