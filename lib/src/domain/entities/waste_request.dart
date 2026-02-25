import 'geo_point.dart';

enum RequestStatus { pending, accepted, cleaning, completed }

extension RequestStatusX on RequestStatus {
  String get label {
    switch (this) {
      case RequestStatus.pending:
        return 'Pending';
      case RequestStatus.accepted:
        return 'Accepted';
      case RequestStatus.cleaning:
        return 'Cleaning';
      case RequestStatus.completed:
        return 'Completed';
    }
  }
}

class WasteRequest {
  const WasteRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.beforeImageUrl,
    required this.location,
    required this.createdAt,
    required this.status,
    this.afterImageUrl,
    this.driverId,
    this.driverName,
    this.driverPhotoUrl,
    this.completedAt,
  });

  final String id;
  final String userId;
  final String userName;
  final String beforeImageUrl;
  final String? afterImageUrl;
  final GeoPoint location;
  final DateTime createdAt;
  final RequestStatus status;
  final String? driverId;
  final String? driverName;
  final String? driverPhotoUrl;
  final DateTime? completedAt;

  WasteRequest copyWith({
    String? id,
    String? userId,
    String? userName,
    String? beforeImageUrl,
    String? afterImageUrl,
    GeoPoint? location,
    DateTime? createdAt,
    RequestStatus? status,
    String? driverId,
    String? driverName,
    String? driverPhotoUrl,
    DateTime? completedAt,
  }) {
    return WasteRequest(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      beforeImageUrl: beforeImageUrl ?? this.beforeImageUrl,
      afterImageUrl: afterImageUrl ?? this.afterImageUrl,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      driverId: driverId ?? this.driverId,
      driverName: driverName ?? this.driverName,
      driverPhotoUrl: driverPhotoUrl ?? this.driverPhotoUrl,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
