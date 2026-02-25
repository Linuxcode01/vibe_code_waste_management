import 'package:flutter/material.dart';

import '../../domain/entities/geo_point.dart';

class MapPreviewCard extends StatelessWidget {
  const MapPreviewCard({
    super.key,
    required this.location,
    required this.height,
    this.title,
    this.actionLabel,
    this.onActionTap,
  });

  final GeoPoint location;
  final double height;
  final String? title;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              title!,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                colorScheme.primaryContainer.withValues(alpha: 0.6),
                colorScheme.tertiaryContainer.withValues(alpha: 0.4),
                colorScheme.surfaceContainer,
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 20,
                left: 20,
                child: Icon(
                  Icons.location_on_rounded,
                  size: 32,
                  color: colorScheme.primary,
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${location.latitude.toStringAsFixed(5)}, '
                      '${location.longitude.toStringAsFixed(5)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (actionLabel != null)
                Positioned(
                  top: 12,
                  right: 12,
                  child: FilledButton.tonalIcon(
                    onPressed: onActionTap,
                    icon: const Icon(Icons.edit_location_alt_rounded, size: 18),
                    label: Text(actionLabel!),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
