class ScheduleModel {
  final String busId;
  final String day;
  final String departureTime;
  final String arrivalTime;
  final String source;
  final String destination;
  final String busName;
  final String busNumber;
  final String totalSeat;
  final String totalStanding;
  final int totalSeatBooked;
  final int totalStandingBooked;
  final DateTime date;

  ScheduleModel({
    required this.busId,
    required this.day,
    required this.departureTime,
    required this.arrivalTime,
    required this.source,
    required this.destination,
    required this.busName,
    required this.busNumber,
    required this.totalSeat,
    required this.totalStanding,
    required this.totalSeatBooked,
    required this.totalStandingBooked,
    required this.date,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      busId: json['busId'] ?? '',
      day: json['day'] ?? '',
      departureTime: json['departureTime'] ?? '',
      arrivalTime: json['arrivalTime'] ?? '',
      source: json['source'] ?? '',
      destination: json['destination'] ?? '',
      busName: json['busName'] ?? '',
      busNumber: json['busNumber'] ?? '',
      totalSeat: json['totalSeat']?.toString() ?? '0',
      totalStanding: json['totalStanding']?.toString() ?? '0',
      totalSeatBooked: json['totalSeatBooked'] ?? 0,
      totalStandingBooked: json['totalStandingBooked'] ?? 0,
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'busId': busId,
      'day': day,
      'departureTime': departureTime,
      'arrivalTime': arrivalTime,
      'source': source,
      'destination': destination,
      'busName': busName,
      'busNumber': busNumber,
      'totalSeat': totalSeat,
      'totalStanding': totalStanding,
      'totalSeatBooked': totalSeatBooked,
      'totalStandingBooked': totalStandingBooked,
      'date': date.toIso8601String(),
    };
  }
}
