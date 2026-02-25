double calculateDistanceKm({
  required double lat1,
  required double lon1,
  required double lat2,
  required double lon2,
}) {
  // MOCK distance (later Haversine formula)
  return ((lat1 - lat2).abs() + (lon1 - lon2).abs()) * 10;
}
