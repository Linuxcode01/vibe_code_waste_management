import 'package:flutter/material.dart';

import '../comman/status_chip.dart';

class WasteRequestCard extends StatelessWidget {
  final String address;
  final String date;
  final String status;
  final VoidCallback onTap;

  const WasteRequestCard({
    super.key,
    required this.address,
    required this.date,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text(address, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(date),
        trailing: StatusChip(status: status),
      ),
    );
  }
}
