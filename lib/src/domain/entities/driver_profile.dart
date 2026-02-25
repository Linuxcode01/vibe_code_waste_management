class DriverProfile {
  const DriverProfile({
    required this.id,
    required this.name,
    required this.phone,
    required this.vehicleNumber,
    required this.vehicleType,
    required this.avatarUrl,
  });

  final String id;
  final String name;
  final String phone;
  final String vehicleNumber;
  final String vehicleType;
  final String avatarUrl;

  DriverProfile copyWith({
    String? id,
    String? name,
    String? phone,
    String? vehicleNumber,
    String? vehicleType,
    String? avatarUrl,
  }) {
    return DriverProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      vehicleType: vehicleType ?? this.vehicleType,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
