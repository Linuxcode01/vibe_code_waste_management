import 'package:flutter/material.dart';

import '../../../models/waste_request_model.dart';
import '../../user/widgets/waste_request_card.dart';

class DriverHistoryPage extends StatelessWidget {
  const DriverHistoryPage({super.key});

  List<WasteRequest> _historyRequests() {
    return [
      WasteRequest(
        id: 'd-1',
        imageUrl: '',
        address: 'Sector 62, Noida',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        status: RequestStatus.completed,
        driverName: 'You',
      ),
      WasteRequest(
        id: 'd-2',
        imageUrl: '',
        address: 'Gomti Nagar, Lucknow',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        status: RequestStatus.completed,
        driverName: 'You',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final requests = _historyRequests();
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (_, index) {
          return WasteRequestCard(request: requests[index], onTap: () {});
        },
      ),
    );
  }
}
