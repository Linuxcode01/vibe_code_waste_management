import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/waste_request_provider.dart';
import '../widgets/waste_request_card.dart';

class UserHistoryPage extends ConsumerWidget {
  const UserHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.watch(wasteRequestProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (_, index) {
          return WasteRequestCard(request: requests[index], onTap: () {});
        },
      ),
    );
  }
}
