import '../../domain/entities/driver_profile.dart';
import '../../domain/entities/geo_point.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/waste_request.dart';

class SeedData {
  static const userProfile = UserProfile(
    id: 'user-1',
    name: 'Chandan Kumar',
    phone: '+91 98765 43210',
    address: 'Sector 21, Noida',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
  );

  static const driverProfile = DriverProfile(
    id: 'driver-1',
    name: 'Ramesh Yadav',
    phone: '+91 91234 56780',
    vehicleNumber: 'UP32 AB 4381',
    vehicleType: 'Mini Truck',
    avatarUrl: 'https://i.pravatar.cc/150?img=22',
  );

  static const userLocation = GeoPoint(
    latitude: 28.6139,
    longitude: 77.2090,
    address: 'Connaught Place, New Delhi',
  );

  static const driverStartLocation = GeoPoint(
    latitude: 28.6117,
    longitude: 77.2170,
    address: 'Mandi House, New Delhi',
  );

  static List<WasteRequest> requests() {
    final now = DateTime.now();
    return <WasteRequest>[
      WasteRequest(
        id: 'wr-101',
        userId: userProfile.id,
        userName: userProfile.name,
        beforeImageUrl: 'https://picsum.photos/seed/waste101/500/300',
        location: const GeoPoint(
          latitude: 28.6144,
          longitude: 77.2064,
          address: 'Gate 3, Connaught Place, New Delhi',
        ),
        createdAt: now.subtract(const Duration(hours: 1, minutes: 30)),
        status: RequestStatus.pending,
      ),
      WasteRequest(
        id: 'wr-102',
        userId: userProfile.id,
        userName: userProfile.name,
        beforeImageUrl: 'https://picsum.photos/seed/waste102/500/300',
        location: const GeoPoint(
          latitude: 28.6172,
          longitude: 77.2103,
          address: 'Block B, Janpath, New Delhi',
        ),
        createdAt: now.subtract(const Duration(hours: 3, minutes: 5)),
        status: RequestStatus.accepted,
        driverId: driverProfile.id,
        driverName: driverProfile.name,
        driverPhotoUrl: driverProfile.avatarUrl,
      ),
      WasteRequest(
        id: 'wr-103',
        userId: userProfile.id,
        userName: userProfile.name,
        beforeImageUrl: 'https://picsum.photos/seed/waste103/500/300',
        location: const GeoPoint(
          latitude: 28.6099,
          longitude: 77.2134,
          address: 'Barakhamba Road, New Delhi',
        ),
        createdAt: now.subtract(const Duration(days: 1, hours: 4)),
        status: RequestStatus.cleaning,
        driverId: driverProfile.id,
        driverName: driverProfile.name,
        driverPhotoUrl: driverProfile.avatarUrl,
      ),
      WasteRequest(
        id: 'wr-104',
        userId: userProfile.id,
        userName: userProfile.name,
        beforeImageUrl: 'https://picsum.photos/seed/waste104/500/300',
        afterImageUrl: 'https://picsum.photos/seed/after104/500/300',
        location: const GeoPoint(
          latitude: 28.6208,
          longitude: 77.2141,
          address: 'Kasturba Gandhi Marg, New Delhi',
        ),
        createdAt: now.subtract(const Duration(days: 2, hours: 1)),
        status: RequestStatus.completed,
        driverId: driverProfile.id,
        driverName: driverProfile.name,
        driverPhotoUrl: driverProfile.avatarUrl,
        completedAt: now.subtract(const Duration(days: 2)),
      ),
      WasteRequest(
        id: 'wr-105',
        userId: userProfile.id,
        userName: userProfile.name,
        beforeImageUrl: 'https://picsum.photos/seed/waste105/500/300',
        afterImageUrl: 'https://picsum.photos/seed/after105/500/300',
        location: const GeoPoint(
          latitude: 28.6024,
          longitude: 77.2258,
          address: 'Tilak Marg, New Delhi',
        ),
        createdAt: now.subtract(const Duration(days: 5, hours: 2)),
        status: RequestStatus.completed,
        driverId: driverProfile.id,
        driverName: driverProfile.name,
        driverPhotoUrl: driverProfile.avatarUrl,
        completedAt: now.subtract(const Duration(days: 5, hours: 1)),
      ),
    ];
  }
}
