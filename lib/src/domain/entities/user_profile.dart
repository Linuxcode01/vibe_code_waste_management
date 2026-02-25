class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.avatarUrl,
  });

  final String id;
  final String name;
  final String phone;
  final String address;
  final String avatarUrl;

  UserProfile copyWith({
    String? id,
    String? name,
    String? phone,
    String? address,
    String? avatarUrl,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
