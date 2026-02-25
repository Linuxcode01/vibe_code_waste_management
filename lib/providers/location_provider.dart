import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/location_model.dart';

class LocationNotifier extends StateNotifier<AppLocation?> {
  LocationNotifier() : super(null);

  void fetchLocation() {
    // MOCK GPS fetch
    state = AppLocation(
      latitude: 28.6139,
      longitude: 77.2090,
      address: "Connaught Place, New Delhi",
    );
  }

  void updateAddress(String newAddress) {
    if (state == null) return;
    state = state!.copyWith(address: newAddress);
  }
}

final locationProvider = StateNotifierProvider<LocationNotifier, AppLocation?>(
  (ref) => LocationNotifier(),
);
