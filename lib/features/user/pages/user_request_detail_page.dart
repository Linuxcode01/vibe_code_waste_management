import 'package:flutter/material.dart';

import '../../../core/widgets/fake_map_view.dart';
import '../../../core/widgets/driver_marker.dart';
import '../../../models/waste_request_model.dart';
import 'location_edit_page.dart';

class UserRequestDetailPage extends StatelessWidget {
  const UserRequestDetailPage({super.key, this.request});

  final WasteRequest? request;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Request Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              color: Colors.grey.shade300,
              child: const Center(child: Text("Waste Image")),
            ),
            const SizedBox(height: 16),
            const Text("Location"),
            SizedBox(
              height: 250,
              child: FakeMapView(overlay: const DriverMarker()),
            ),
            const SizedBox(height: 16),
            const Text("Driver Details"),
            ListTile(
              title: const Text("Pickup Location"),
              subtitle: Text(request?.address ?? "Not available"),
              trailing: IconButton(
                icon: const Icon(Icons.edit_location),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LocationEditPage()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
