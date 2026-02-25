import 'package:demo_app/pages/user/request_detail_page.dart';
import 'package:flutter/material.dart';
import '../../widgets/cards/waste_request_card.dart';
import '../../widgets/common/empty_state.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  List<_WasteRequestItem> _todayRequests() {
    return [
      const _WasteRequestItem(
        address: "Sector 21, Noida",
        date: "Today • 10:30 AM",
        status: "Pending",
      ),
      const _WasteRequestItem(
        address: "Huzurganj, Lucknow",
        date: "Today • 8:15 AM",
        status: "Accepted",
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
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Open Camera")));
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
                  final req = requests[index];

                  return WasteRequestCard(
                    address: req.address,
                    date: req.date,
                    status: req.status,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RequestDetailPage(),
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

class _WasteRequestItem {
  const _WasteRequestItem({
    required this.address,
    required this.date,
    required this.status,
  });

  final String address;
  final String date;
  final String status;
}
