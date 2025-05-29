class LocationEntity {
  final String busId;
  final double lat;
  final double lng;
  final DateTime timestamp;

  LocationEntity({
    required this.busId,
    required this.lat,
    required this.lng,
    required this.timestamp,
  });
}