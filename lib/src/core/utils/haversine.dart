import 'dart:math' as math;

double haversineDistanceKm({
  required double lat1,
  required double lon1,
  required double lat2,
  required double lon2,
}) {
  const earthRadiusKm = 6371.0;

  final latDistance = _degreesToRadians(lat2 - lat1);
  final lonDistance = _degreesToRadians(lon2 - lon1);

  final a =
      math.sin(latDistance / 2) * math.sin(latDistance / 2) +
      math.cos(_degreesToRadians(lat1)) *
          math.cos(_degreesToRadians(lat2)) *
          math.sin(lonDistance / 2) *
          math.sin(lonDistance / 2);

  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

  return earthRadiusKm * c;
}

double _degreesToRadians(double degrees) => degrees * (math.pi / 180.0);
