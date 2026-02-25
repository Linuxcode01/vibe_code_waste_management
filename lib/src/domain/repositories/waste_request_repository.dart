import '../entities/driver_profile.dart';
import '../entities/waste_request.dart';

abstract class WasteRequestRepository {
  Stream<List<WasteRequest>> watchRequests();

  Future<List<WasteRequest>> fetchRequests();

  Future<WasteRequest?> findById(String requestId);

  Future<void> submitRequest(WasteRequest request);

  Future<void> assignDriver({
    required String requestId,
    required DriverProfile driver,
  });

  Future<void> updateStatus({
    required String requestId,
    required RequestStatus status,
    String? afterImageUrl,
    DateTime? completedAt,
  });
}
