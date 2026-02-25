import '../../domain/entities/driver_profile.dart';
import '../../domain/entities/geo_point.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/waste_request.dart';
import '../../domain/repositories/media_repository.dart';
import '../../domain/repositories/waste_request_repository.dart';

class RequestController {
  RequestController({
    required WasteRequestRepository requestRepository,
    required MediaRepository mediaRepository,
  }) : _requestRepository = requestRepository,
       _mediaRepository = mediaRepository;

  final WasteRequestRepository _requestRepository;
  final MediaRepository _mediaRepository;

  Future<void> submitRequest({
    required UserProfile user,
    required GeoPoint location,
    required String imagePath,
  }) async {
    final uploadedImageUrl = await _mediaRepository.uploadImage(
      localPath: imagePath,
      folder: 'before-cleaning',
    );

    final request = WasteRequest(
      id: 'wr-${DateTime.now().millisecondsSinceEpoch}',
      userId: user.id,
      userName: user.name,
      beforeImageUrl: uploadedImageUrl,
      location: location,
      createdAt: DateTime.now(),
      status: RequestStatus.pending,
    );

    await _requestRepository.submitRequest(request);
  }

  Future<void> acceptRequest({
    required String requestId,
    required DriverProfile driver,
  }) async {
    await _requestRepository.assignDriver(requestId: requestId, driver: driver);
  }

  Future<void> startCleaning(String requestId) {
    return _requestRepository.updateStatus(
      requestId: requestId,
      status: RequestStatus.cleaning,
    );
  }

  Future<void> completeRequest({
    required String requestId,
    String? afterCleaningImagePath,
  }) async {
    String? afterImageUrl;

    if (afterCleaningImagePath != null && afterCleaningImagePath.isNotEmpty) {
      afterImageUrl = await _mediaRepository.uploadImage(
        localPath: afterCleaningImagePath,
        folder: 'after-cleaning',
      );
    }

    await _requestRepository.updateStatus(
      requestId: requestId,
      status: RequestStatus.completed,
      afterImageUrl: afterImageUrl,
      completedAt: DateTime.now(),
    );
  }
}
