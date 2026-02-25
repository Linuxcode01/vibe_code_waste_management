import 'package:flutter/material.dart';

import '../../domain/entities/waste_request.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final RequestStatus status;

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(status, Theme.of(context).brightness);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Color _statusColor(RequestStatus status, Brightness brightness) {
    switch (status) {
      case RequestStatus.pending:
        return brightness == Brightness.dark
            ? const Color(0xFFFFC857)
            : const Color(0xFF9A6700);
      case RequestStatus.accepted:
        return brightness == Brightness.dark
            ? const Color(0xFF69B3FF)
            : const Color(0xFF0056B3);
      case RequestStatus.cleaning:
        return brightness == Brightness.dark
            ? const Color(0xFF53D6C3)
            : const Color(0xFF00695C);
      case RequestStatus.completed:
        return brightness == Brightness.dark
            ? const Color(0xFF7EE787)
            : const Color(0xFF1B7A33);
    }
  }
}
