import 'dart:async';

import '../../domain/entities/driver_profile.dart';
import '../../domain/entities/waste_request.dart';
import '../../domain/repositories/waste_request_repository.dart';

class InMemoryWasteRequestRepository implements WasteRequestRepository {
  InMemoryWasteRequestRepository({required List<WasteRequest> seedRequests})
    : _requests = List<WasteRequest>.from(seedRequests);

  final StreamController<List<WasteRequest>> _controller =
      StreamController<List<WasteRequest>>.broadcast();

  final List<WasteRequest> _requests;

  List<WasteRequest> _sorted() {
    final snapshot = List<WasteRequest>.from(_requests)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return snapshot;
  }

  void _emit() {
    _controller.add(_sorted());
  }

  @override
  Stream<List<WasteRequest>> watchRequests() async* {
    yield _sorted();
    yield* _controller.stream;
  }

  @override
  Future<List<WasteRequest>> fetchRequests() async {
    return _sorted();
  }

  @override
  Future<WasteRequest?> findById(String requestId) async {
    for (final request in _requests) {
      if (request.id == requestId) {
        return request;
      }
    }
    return null;
  }

  @override
  Future<void> submitRequest(WasteRequest request) async {
    _requests.add(request);
    _emit();
  }

  @override
  Future<void> assignDriver({
    required String requestId,
    required DriverProfile driver,
  }) async {
    for (var index = 0; index < _requests.length; index++) {
      final request = _requests[index];
      if (request.id == requestId) {
        _requests[index] = request.copyWith(
          driverId: driver.id,
          driverName: driver.name,
          driverPhotoUrl: driver.avatarUrl,
          status: RequestStatus.accepted,
        );
        _emit();
        return;
      }
    }
  }

  @override
  Future<void> updateStatus({
    required String requestId,
    required RequestStatus status,
    String? afterImageUrl,
    DateTime? completedAt,
  }) async {
    for (var index = 0; index < _requests.length; index++) {
      final request = _requests[index];
      if (request.id == requestId) {
        _requests[index] = request.copyWith(
          status: status,
          afterImageUrl: afterImageUrl ?? request.afterImageUrl,
          completedAt: completedAt ?? request.completedAt,
        );
        _emit();
        return;
      }
    }
  }

  void dispose() {
    _controller.close();
  }
}
