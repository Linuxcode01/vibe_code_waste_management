import 'package:flutter/material.dart';

class DriverInfoCard extends StatelessWidget {
  final String name;
  final String vehicleNumber;
  final double distanceKm;

  const DriverInfoCard({
    super.key,
    required this.name,
    required this.vehicleNumber,
    required this.distanceKm,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name),
        subtitle: Text("Vehicle: $vehicleNumber"),
        trailing: Text("${distanceKm.toStringAsFixed(1)} km"),
      ),
    );
  }
}
