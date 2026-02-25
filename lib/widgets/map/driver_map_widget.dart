import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DriverMapWidget extends StatefulWidget {
  const DriverMapWidget({super.key});

  @override
  State<DriverMapWidget> createState() => _DriverMapWidgetState();
}

class _DriverMapWidgetState extends State<DriverMapWidget> {
  final LatLng _driverLocation = const LatLng(26.8467, 80.9462); // Lucknow

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(target: _driverLocation, zoom: 14),
      markers: {
        Marker(
          markerId: const MarkerId("driver"),
          position: _driverLocation,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
        ),
      },
      myLocationEnabled: true,
    );
  }
}
