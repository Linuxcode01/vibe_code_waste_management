import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/request_card.dart';
import 'user_request_compose_screen.dart';
import 'user_request_detail_screen.dart';

class UserHomeScreen extends ConsumerWidget {
  const UserHomeScreen({super.key, this.onOpenProfile});

  final VoidCallback? onOpenProfile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestsAsync = ref.watch(todayRequestsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('WasteCare User'),
        actions: [
          IconButton(
            onPressed: onOpenProfile,
            icon: const Icon(Icons.account_circle_rounded),
            tooltip: 'Profile',
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;
          final requestsList = requestsAsync.when(
            data: (requests) {
              if (requests.isEmpty) {
                return const EmptyStateView(
                  icon: Icons.inbox_rounded,
                  title: 'No requests for today',
                  message:
                      'Tap the camera button to report a new waste pickup request.',
                );
              }

              return ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: requests.length,
                itemBuilder: (context, index) {
                  final request = requests[index];
                  final driverInfo = request.driverName == null
                      ? 'Driver not assigned'
                      : 'Driver: ${request.driverName}';

                  return RequestCard(
                    request: request,
                    subtitle: driverInfo,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              UserRequestDetailScreen(requestId: request.id),
                        ),
                      );
                    },
                    trailing: const Icon(Icons.chevron_right_rounded),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) {
              return EmptyStateView(
                icon: Icons.error_outline_rounded,
                title: 'Unable to load requests',
                message: '$error',
              );
            },
          );

          final requestSection = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today's Waste Requests",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Expanded(child: requestsList),
            ],
          );

          final cta = _CameraCtaCard(
            onCaptureTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const UserRequestComposeScreen(),
                ),
              );
            },
          );

          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 4, child: cta),
                        const SizedBox(width: 18),
                        Expanded(flex: 6, child: requestSection),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        cta,
                        const SizedBox(height: 18),
                        Expanded(child: requestSection),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _CameraCtaCard extends StatelessWidget {
  const _CameraCtaCard({required this.onCaptureTap});

  final VoidCallback onCaptureTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            colorScheme.primaryContainer,
            colorScheme.secondaryContainer.withValues(alpha: 0.8),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Capture & Report Waste',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            'Take a photo, verify location, and submit request instantly.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          FloatingActionButton.large(
            heroTag: 'user-camera-cta',
            onPressed: onCaptureTap,
            child: const Icon(Icons.camera_alt_rounded, size: 32),
          ),
        ],
      ),
    );
  }
}
