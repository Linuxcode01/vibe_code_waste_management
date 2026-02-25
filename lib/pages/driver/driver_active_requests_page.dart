import 'package:flutter/material.dart';
import '../../widgets/cards/waste_request_card.dart';
import '../../widgets/comman/empty_state.dart';
import 'complete_pickup_page.dart';

class DriverActiveRequestsPage extends StatelessWidget {
  const DriverActiveRequestsPage({super.key});

  List<_DriverRequest> _getActiveRequests() {
    return [
      const _DriverRequest(
        address: "Alambagh, Lucknow",
        date: "Today • 11:20 AM",
        status: "Accepted",
      ),
      const _DriverRequest(
        address: "Charbagh, Lucknow",
        date: "Today • 9:40 AM",
        status: "Accepted",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final requests = _getActiveRequests();

    return Scaffold(
      appBar: AppBar(title: const Text("Active Pickups")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: requests.isEmpty
            ? const EmptyStateWidget(
                message: "No active pickup requests",
                icon: Icons.assignment_turned_in_outlined,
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
                          builder: (_) => const CompletePickupPage(),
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

class _DriverRequest {
  const _DriverRequest({
    required this.address,
    required this.date,
    required this.status,
  });

  final String address;
  final String date;
  final String status;
}
