import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/fake_map_view.dart';
import '../../../core/widgets/driver_marker.dart';
import '../../../pages/driver/driver_active_requests_page.dart';
import '../../../pages/driver/driver_history_page.dart';
import '../../../providers/driver_location_provider.dart';
import '../widgets/incoming_request_popup.dart';

class DriverHomePage extends ConsumerWidget {
  const DriverHomePage({super.key});

  // ref.read(wasteRequestProvider.notifier)
  //     .updateStatus(requestId, RequestStatus.accepted);
  //
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Driver Map"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DriverActiveRequestsPage(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DriverHistoryPage()),
              );
            },
          ),
        ],
      ),

      body: FakeMapView(
        overlay: Stack(
          children: [
            const DriverMarker(),
            const Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: IncomingRequestPopup(),
            ),
            FloatingActionButton(
              onPressed: () {
                ref.read(driverLocationProvider.notifier).moveDriver();
              },
              child: const Icon(Icons.directions_car),
            ),
          ],
        ),
      ),
    );
  }
}
