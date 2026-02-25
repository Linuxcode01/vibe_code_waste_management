import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/location_model.dart';

class DriverLocationNotifier extends StateNotifier<AppLocation> {
  DriverLocationNotifier()
    : super(
        AppLocation(
          latitude: 28.6100,
          longitude: 77.2300,
          address: "Driver Current Location",
        ),
      );

  void moveDriver() {
    // fake movement
    state = state.copyWith(
      latitude: state.latitude + 0.001,
      longitude: state.longitude + 0.001,
    );
  }
}

final driverLocationProvider =
    StateNotifierProvider<DriverLocationNotifier, AppLocation>(
      (ref) => DriverLocationNotifier(),
    );
