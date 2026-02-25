import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/waste_request.dart';
import '../../providers/app_providers.dart';
import '../../widgets/map_preview_card.dart';
import '../../widgets/status_timeline.dart';

class UserRequestDetailScreen extends ConsumerWidget {
  const UserRequestDetailScreen({super.key, required this.requestId});

  final String requestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestAsync = ref.watch(requestByIdProvider(requestId));

    return requestAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) {
        return Scaffold(
          appBar: AppBar(title: const Text('Request Details')),
          body: Center(child: Text('Error: $error')),
        );
      },
      data: (request) {
        if (request == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Request Details')),
            body: const Center(child: Text('Request not found.')),
          );
        }

        final driverLocationAsync = ref.watch(driverLocationProvider);

        return Scaffold(
          appBar: AppBar(title: const Text('Request Details')),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 780;

              final mainSection = <Widget>[
                _ImageCard(
                  title: 'Waste Photo',
                  imageUrl: request.beforeImageUrl,
                ),
                const SizedBox(height: 16),
                MapPreviewCard(
                  title: 'Pickup Location',
                  location: request.location,
                  height: 190,
                  actionLabel: 'Edit',
                  onActionTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Edit location can be managed from new request.',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _DriverSection(
                  request: request,
                  driverLocationAsync: driverLocationAsync,
                ),
              ];

              final statusSection = Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status Timeline',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      StatusTimeline(currentStatus: request.status),
                    ],
                  ),
                ),
              );

              final completedSection =
                  request.status == RequestStatus.completed &&
                      request.afterImageUrl != null
                  ? Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: _ImageCard(
                        title: 'After Cleaning Photo',
                        imageUrl: request.afterImageUrl!,
                      ),
                    )
                  : const SizedBox.shrink();

              return SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: isWide
                      ? Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: Column(children: mainSection),
                                ),
                                const SizedBox(width: 16),
                                Expanded(flex: 4, child: statusSection),
                              ],
                            ),
                            completedSection,
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ...mainSection,
                            const SizedBox(height: 16),
                            statusSection,
                            completedSection,
                          ],
                        ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _DriverSection extends StatelessWidget {
  const _DriverSection({
    required this.request,
    required this.driverLocationAsync,
  });

  final WasteRequest request;
  final AsyncValue driverLocationAsync;

  @override
  Widget build(BuildContext context) {
    if (request.driverName == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const CircleAvatar(child: Icon(Icons.person_outline_rounded)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'No driver assigned yet. Once assigned, live tracking will appear here.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Driver Details',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: request.driverPhotoUrl == null
                      ? null
                      : NetworkImage(request.driverPhotoUrl!),
                  child: request.driverPhotoUrl == null
                      ? const Icon(Icons.person)
                      : null,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    request.driverName!,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            driverLocationAsync.when(
              data: (location) => MapPreviewCard(
                location: location,
                height: 150,
                title: 'Driver Live Location',
              ),
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stackTrace) =>
                  const Text('Live location unavailable.'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageCard extends StatelessWidget {
  const _ImageCard({required this.title, required this.imageUrl});

  final String title;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 220,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                alignment: Alignment.center,
                child: const Icon(Icons.image_not_supported_outlined, size: 34),
              );
            },
          ),
        ),
      ],
    );
  }
}
