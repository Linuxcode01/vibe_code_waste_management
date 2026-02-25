import '../entities/geo_point.dart';

abstract class DriverTrackingRepository {
  Stream<GeoPoint> watchDriverLocation(String driverId);

  Future<void> setOnline({required String driverId, required bool isOnline});

  bool isOnline(String driverId);
}
