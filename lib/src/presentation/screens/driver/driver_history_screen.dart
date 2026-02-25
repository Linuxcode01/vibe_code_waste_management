import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/date_utils.dart';
import '../../providers/app_providers.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/request_card.dart';
import 'driver_job_detail_screen.dart';

class DriverHistoryScreen extends ConsumerWidget {
  const DriverHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(driverHistoryRangeProvider);
    final historyAsync = ref.watch(driverHistoryRequestsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Completed Jobs')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final option in DriverHistoryRange.values)
                    ChoiceChip(
                      label: Text(_label(option)),
                      selected: range == option,
                      onSelected: (_) {
                        ref.read(driverHistoryRangeProvider.notifier).state =
                            option;
                      },
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: historyAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => EmptyStateView(
                    icon: Icons.error_outline,
                    title: 'Unable to load history',
                    message: '$error',
                  ),
                  data: (history) {
                    if (history.isEmpty) {
                      return const EmptyStateView(
                        icon: Icons.history_toggle_off_rounded,
                        title: 'No completed jobs',
                        message: 'Completed jobs will appear here.',
                      );
                    }

                    return ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final request = history[index];
                        final completedAt =
                            request.completedAt ?? request.createdAt;
                        final subtitle =
                            'Completed on ${formatDayHeader(completedAt)}';

                        return RequestCard(
                          request: request,
                          subtitle: subtitle,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DriverJobDetailScreen(
                                  requestId: request.id,
                                ),
                              ),
                            );
                          },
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

  String _label(DriverHistoryRange range) {
    switch (range) {
      case DriverHistoryRange.all:
        return 'All';
      case DriverHistoryRange.today:
        return 'Today';
      case DriverHistoryRange.week:
        return 'Last 7 Days';
      case DriverHistoryRange.month:
        return 'Last 30 Days';
    }
  }
}
