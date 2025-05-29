class LocationModel {
  final String busId;
  final double lat;
  final double lng;
  final String timestamp;

  LocationModel({
    required this.busId,
    required this.lat,
    required this.lng,
    required this.timestamp,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      busId: json['busId'],
      lat: json['lat'],
      lng: json['lng'],
      timestamp: json['timestamp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'busId': busId,
      'lat': lat,
      'lng': lng,
      'timestamp': timestamp,
    };
  }
}