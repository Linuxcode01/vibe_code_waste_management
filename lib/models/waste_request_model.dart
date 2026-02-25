enum RequestStatus { pending, accepted, inProgress, completed }

class WasteRequest {
  final String id;
  final String imageUrl;
  final String address;
  final DateTime createdAt;
  final RequestStatus status;
  final String? driverName;
  final String? driverImageUrl;

  WasteRequest({
    required this.id,
    required this.imageUrl,
    required this.address,
    required this.createdAt,
    required this.status,
    this.driverName,
    this.driverImageUrl,
  });
}
