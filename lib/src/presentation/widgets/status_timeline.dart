import 'package:flutter/material.dart';

import '../../domain/entities/waste_request.dart';

class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key, required this.currentStatus});

  final RequestStatus currentStatus;

  @override
  Widget build(BuildContext context) {
    const steps = <RequestStatus>[
      RequestStatus.pending,
      RequestStatus.accepted,
      RequestStatus.cleaning,
      RequestStatus.completed,
    ];

    return Column(
      children: [
        for (var index = 0; index < steps.length; index++)
          _TimelineStep(
            label: steps[index].label,
            active: index <= currentStatus.index,
            isLast: index == steps.length - 1,
          ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.label,
    required this.active,
    required this.isLast,
  });

  final String label;
  final bool active;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).colorScheme.primary;
    final inactiveColor = Theme.of(context).colorScheme.outlineVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          child: Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: active ? activeColor : Colors.transparent,
                  border: Border.all(
                    color: active ? activeColor : inactiveColor,
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 28,
                  color: active ? activeColor : inactiveColor,
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
