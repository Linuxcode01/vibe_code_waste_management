import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/haversine.dart';
import '../../providers/app_providers.dart';

class DriverHomeScreen extends ConsumerStatefulWidget {
  const DriverHomeScreen({super.key, this.onOpenProfile});

  final VoidCallback? onOpenProfile;

  @override
  ConsumerState<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends ConsumerState<DriverHomeScreen> {
  final Set<String> _ignoredRequests = <String>{};

  @override
  Widget build(BuildContext context) {
    final isOnline = ref.watch(driverOnlineProvider);
    final incomingAsync = ref.watch(incomingRequestProvider);
    final driverLocationAsync = ref.watch(driverLocationProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Control Center'),
        actions: [
          IconButton(
            onPressed: widget.onOpenProfile,
            icon: const Icon(Icons.account_circle_rounded),
            tooltip: 'Profile',
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: driverLocationAsync.when(
              data: (location) => _MapCanvas(
                latitude: location.latitude,
                longitude: location.longitude,
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) =>
                  Center(child: Text('Error: $error')),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 16,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Icon(
                      isOnline
                          ? Icons.wifi_tethering_rounded
                          : Icons.wifi_off_rounded,
                      color: isOnline
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isOnline ? 'Driver is Online' : 'Driver is Offline',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Switch(
                      value: isOnline,
                      onChanged: (value) {
                        ref
                            .read(driverOnlineProvider.notifier)
                            .setOnline(value);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 18,
            child: incomingAsync.when(
              data: (request) {
                if (request == null || _ignoredRequests.contains(request.id)) {
                  return const SizedBox.shrink();
                }

                return driverLocationAsync.when(
                  data: (location) {
                    final distanceKm = haversineDistanceKm(
                      lat1: location.latitude,
                      lon1: location.longitude,
                      lat2: request.location.latitude,
                      lon2: request.location.longitude,
                    );

                    return _IncomingRequestCard(
                      userName: request.userName,
                      address: request.location.address,
                      distanceKm: distanceKm,
                      onAccept: () async {
                        await ref
                            .read(requestControllerProvider)
                            .acceptRequest(
                              requestId: request.id,
                              driver: ref.read(driverProfileProvider),
                            );
                        if (!context.mounted) {
                          return;
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Request accepted.')),
                        );
                      },
                      onReject: () {
                        setState(() {
                          _ignoredRequests.add(request.id);
                        });
                      },
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (error, stackTrace) => const SizedBox.shrink(),
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, stackTrace) => const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapCanvas extends StatelessWidget {
  const _MapCanvas({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.8),
            colorScheme.surfaceContainer,
            colorScheme.secondaryContainer.withValues(alpha: 0.5),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.my_location_rounded,
              size: 46,
              color: colorScheme.primary,
            ),
            const SizedBox(height: 10),
            Text(
              'Live Driver Location',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _IncomingRequestCard extends StatelessWidget {
  const _IncomingRequestCard({
    required this.userName,
    required this.address,
    required this.distanceKm,
    required this.onAccept,
    required this.onReject,
  });

  final String userName;
  final String address;
  final double distanceKm;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Incoming Pickup Request',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text('User: $userName'),
            Text('Address: $address'),
            Text('Distance: ${distanceKm.toStringAsFixed(2)} km'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onReject,
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: onAccept,
                    child: const Text('Accept'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
