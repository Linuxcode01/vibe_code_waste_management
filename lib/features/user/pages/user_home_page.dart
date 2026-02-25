import 'package:flutter/material.dart';

import '../../../models/waste_request_model.dart';
import '../../../pages/user/capture_waste_page.dart';
import '../../../widgets/comman/empty_state.dart';
import '../widgets/waste_request_card.dart';
import 'user_request_detail_page.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  List<WasteRequest> _todayRequests() {
    return [
      WasteRequest(
        id: 'u-1',
        imageUrl: '',
        address: 'Sector 21, Noida',
        createdAt: DateTime.now(),
        status: RequestStatus.pending,
      ),
      WasteRequest(
        id: 'u-2',
        imageUrl: '',
        address: 'Huzurganj, Lucknow',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        status: RequestStatus.accepted,
        driverName: 'Ramesh Kumar',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final requests = _todayRequests();

    return Scaffold(
      appBar: AppBar(title: const Text("Waste Pickup")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CaptureWastePage()),
          );
        },
        child: const Icon(Icons.camera_alt),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: requests.isEmpty
            ? const EmptyStateWidget(
                message: "No waste pickup requests today",
                icon: Icons.delete_outline,
              )
            : ListView.builder(
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final request = requests[index];

                  return WasteRequestCard(
                    request: request,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              UserRequestDetailPage(request: request),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
