import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class UserTrackingMap extends StatelessWidget {
  const UserTrackingMap({super.key});

  @override
  Widget build(BuildContext context) {
    final LatLng pickupLocation = const LatLng(26.8467, 80.9462);

    final LatLng driverLocation = const LatLng(26.8500, 80.9500);

    return GoogleMap(
      initialCameraPosition: CameraPosition(target: pickupLocation, zoom: 13),
      markers: {
        Marker(markerId: const MarkerId("pickup"), position: pickupLocation),
        Marker(
          markerId: const MarkerId("driver"),
          position: driverLocation,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      },
    );
  }
}
