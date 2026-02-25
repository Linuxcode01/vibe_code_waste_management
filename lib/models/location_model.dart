class AppLocation {
  final double latitude;
  final double longitude;
  final String address;

  AppLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  AppLocation copyWith({double? latitude, double? longitude, String? address}) {
    return AppLocation(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
    );
  }
}
