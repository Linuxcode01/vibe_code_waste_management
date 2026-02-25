import 'package:flutter/material.dart';
import '../../widgets/cards/waste_request_card.dart';
import '../../widgets/common/empty_state.dart';

class DriverHistoryPage extends StatelessWidget {
  const DriverHistoryPage({super.key});

  List<_DriverRequest> _getHistoryRequests() {
    return [
      const _DriverRequest(
        address: "Gomti Nagar, Lucknow",
        date: "Yesterday • 6:30 PM",
        status: "Completed",
      ),
      const _DriverRequest(
        address: "Aminabad, Lucknow",
        date: "Yesterday • 4:10 PM",
        status: "Completed",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final history = _getHistoryRequests();

    return Scaffold(
      appBar: AppBar(title: const Text("Pickup History")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: history.isEmpty
            ? const EmptyStateWidget(
                message: "No pickup history available",
                icon: Icons.history,
              )
            : ListView.builder(
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final req = history[index];
                  return WasteRequestCard(
                    address: req.address,
                    date: req.date,
                    status: req.status,
                    onTap: () {
                      // Read-only detail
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
