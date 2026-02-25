import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/location_provider.dart';
import '../../../providers/driver_location_provider.dart';
import '../../../providers/waste_request_provider.dart';
import '../../../core/utils/distance_utils.dart';
import '../../../models/waste_request_model.dart';

class IncomingRequestPopup extends ConsumerWidget {
  const IncomingRequestPopup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.watch(wasteRequestProvider);
    final userLocation = ref.watch(locationProvider);
    final driverLocation = ref.watch(driverLocationProvider);

    if (requests.isEmpty || userLocation == null) {
      return const SizedBox.shrink();
    }

    final request = requests.first;

    final distance = calculateDistanceKm(
      lat1: driverLocation.latitude,
      lon1: driverLocation.longitude,
      lat2: userLocation.latitude,
      lon2: userLocation.longitude,
    );

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "New Pickup Request",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("📍 ${request.address}"),
            Text("📏 ${distance.toStringAsFixed(1)} km away"),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ref
                          .read(wasteRequestProvider.notifier)
                          .updateStatus(request.id, RequestStatus.accepted);
                    },
                    child: const Text("Accept"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Reject"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
