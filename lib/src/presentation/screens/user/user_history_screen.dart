import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_utils.dart';
import '../../../domain/entities/waste_request.dart';
import '../../providers/app_providers.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/request_card.dart';
import 'user_request_detail_screen.dart';

class UserHistoryScreen extends ConsumerWidget {
  const UserHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedStatus = ref.watch(userHistoryStatusFilterProvider);
    final historyAsync = ref.watch(userHistoryRequestsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: selectedStatus == null,
                      onSelected: (_) {
                        ref
                                .read(userHistoryStatusFilterProvider.notifier)
                                .state =
                            null;
                      },
                    ),
                    const SizedBox(width: 8),
                    for (final status in RequestStatus.values) ...[
                      ChoiceChip(
                        label: Text(status.label),
                        selected: selectedStatus == status,
                        onSelected: (_) {
                          ref
                                  .read(
                                    userHistoryStatusFilterProvider.notifier,
                                  )
                                  .state =
                              status;
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: historyAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) {
                    return EmptyStateView(
                      icon: Icons.error_outline,
                      title: 'Error',
                      message: '$error',
                    );
                  },
                  data: (history) {
                    if (history.isEmpty) {
                      return const EmptyStateView(
                        icon: Icons.history_toggle_off_rounded,
                        title: 'No matching history',
                        message:
                            'Try changing status filter to see past requests.',
                      );
                    }

                    final grouped = <String, List<WasteRequest>>{};
                    for (final request in history) {
                      final key = formatDayHeader(request.createdAt);
                      grouped
                          .putIfAbsent(key, () => <WasteRequest>[])
                          .add(request);
                    }

                    final keys = grouped.keys.toList();

                    return ListView.builder(
                      itemCount: keys.length,
                      itemBuilder: (context, index) {
                        final sectionKey = keys[index];
                        final items = grouped[sectionKey]!;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                sectionKey,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                            for (final request in items)
                              RequestCard(
                                request: request,
                                subtitle: request.driverName == null
                                    ? 'No driver assigned'
                                    : 'Driver: ${request.driverName}',
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => UserRequestDetailScreen(
                                        requestId: request.id,
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
