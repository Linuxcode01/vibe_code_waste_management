import 'package:flutter/material.dart';
import '../../../models/waste_request_model.dart';

class WasteRequestCard extends StatelessWidget {
  final WasteRequest request;
  final VoidCallback onTap;

  const WasteRequestCard({
    super.key,
    required this.request,
    required this.onTap,
  });

  Color _statusColor(RequestStatus status) {
    switch (status) {
      case RequestStatus.pending:
        return Colors.orange;
      case RequestStatus.accepted:
        return Colors.blue;
      case RequestStatus.inProgress:
        return Colors.purple;
      case RequestStatus.completed:
        return Colors.green;
    }
  }

  String _statusText(RequestStatus status) {
    return status.name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 50,
          height: 50,
          color: Colors.grey.shade300,
          child: const Icon(Icons.image),
        ),
        title: Text(request.address),
        subtitle: Text(request.driverName ?? "No driver assigned"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _statusColor(request.status),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _statusText(request.status),
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ),
    );
  }
}
