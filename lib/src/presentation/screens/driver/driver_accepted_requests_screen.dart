import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/haversine.dart';
import '../../providers/app_providers.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/request_card.dart';
import 'driver_job_detail_screen.dart';

class DriverAcceptedRequestsScreen extends ConsumerWidget {
  const DriverAcceptedRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestsAsync = ref.watch(driverAcceptedRequestsProvider);
    final driverLocationAsync = ref.watch(driverLocationProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Accepted Jobs')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: requestsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => EmptyStateView(
              icon: Icons.error_outline,
              title: 'Unable to load jobs',
              message: '$error',
            ),
            data: (requests) {
              if (requests.isEmpty) {
                return const EmptyStateView(
                  icon: Icons.assignment_late_outlined,
                  title: 'No active jobs',
                  message:
                      'Accepted jobs will appear here once you accept requests.',
                );
              }

              return ListView.builder(
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final request = requests[index];

                  final subtitle = driverLocationAsync.when(
                    data: (driverLocation) {
                      final distance = haversineDistanceKm(
                        lat1: driverLocation.latitude,
                        lon1: driverLocation.longitude,
                        lat2: request.location.latitude,
                        lon2: request.location.longitude,
                      );
                      return '${distance.toStringAsFixed(2)} km away';
                    },
                    loading: () => 'Calculating distance...',
                    error: (error, stackTrace) => 'Distance unavailable',
                  );

                  return RequestCard(
                    request: request,
                    subtitle: subtitle,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              DriverJobDetailScreen(requestId: request.id),
                        ),
                      );
                    },
                    trailing: const Icon(Icons.chevron_right_rounded),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
