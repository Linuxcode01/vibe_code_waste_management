import 'dart:async';

import '../../domain/entities/geo_point.dart';
import '../../domain/repositories/driver_tracking_repository.dart';

class InMemoryDriverTrackingRepository implements DriverTrackingRepository {
  InMemoryDriverTrackingRepository({
    required Map<String, GeoPoint> seedLocations,
  }) : _currentLocations = Map<String, GeoPoint>.from(seedLocations);

  final Map<String, GeoPoint> _currentLocations;
  final Map<String, bool> _onlineByDriver = <String, bool>{};

  @override
  bool isOnline(String driverId) {
    return _onlineByDriver[driverId] ?? true;
  }

  @override
  Future<void> setOnline({
    required String driverId,
    required bool isOnline,
  }) async {
    _onlineByDriver[driverId] = isOnline;
  }

  @override
  Stream<GeoPoint> watchDriverLocation(String driverId) async* {
    var current =
        _currentLocations[driverId] ??
        const GeoPoint(
          latitude: 28.6139,
          longitude: 77.2090,
          address: 'City Center',
        );

    yield current;

    var tick = 0;
    while (true) {
      await Future<void>.delayed(const Duration(seconds: 3));

      if (!isOnline(driverId)) {
        yield current;
        continue;
      }

      final latDelta = tick.isEven ? 0.00035 : -0.00018;
      final lonDelta = tick % 3 == 0 ? 0.00022 : -0.00014;

      current = current.copyWith(
        latitude: current.latitude + latDelta,
        longitude: current.longitude + lonDelta,
      );
      _currentLocations[driverId] = current;

      yield current;
      tick += 1;
    }
  }
}
