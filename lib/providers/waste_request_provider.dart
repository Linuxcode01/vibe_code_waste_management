import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/waste_request_model.dart';
import '../mock/mock_data.dart';

class WasteRequestNotifier extends StateNotifier<List<WasteRequest>> {
  WasteRequestNotifier() : super(MockData.todayRequests);

  void addRequest(WasteRequest request) {
    state = [request, ...state];
  }

  void updateStatus(String id, RequestStatus status) {
    state = [
      for (final req in state)
        if (req.id == id)
          WasteRequest(
            id: req.id,
            imageUrl: req.imageUrl,
            address: req.address,
            createdAt: req.createdAt,
            status: status,
            driverName: req.driverName,
            driverImageUrl: req.driverImageUrl,
          )
        else
          req,
    ];
  }
}

final wasteRequestProvider =
    StateNotifierProvider<WasteRequestNotifier, List<WasteRequest>>(
      (ref) => WasteRequestNotifier(),
    );
