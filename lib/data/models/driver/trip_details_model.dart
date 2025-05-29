class BusNumber {
  final String id;
  final String name;

  BusNumber({required this.id, required this.name});

  factory BusNumber.fromJson(Map<String, dynamic> json) {
    return BusNumber(id: json['_id'] ?? '', name: json['name'] ?? '');
  }
}

class TripDetailsModel {
  final String id;
  final String schedule;
  final String userId;
  final int price;
  final BusNumber busNumber;
  final String seatNumber;
  final String source;
  final String destination;
  final DateTime date;
  final String time;
  final String qrCode;
  final List<String> avaiableSeat;
  final String status;
  final String key;
  final DateTime createdAt;
  final DateTime updatedAt;

  TripDetailsModel({
    required this.id,
    required this.schedule,
    required this.userId,
    required this.price,
    required this.busNumber,
    required this.seatNumber,
    required this.source,
    required this.destination,
    required this.date,
    required this.time,
    required this.qrCode,
    required this.avaiableSeat,
    required this.status,
    required this.key,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TripDetailsModel.fromJson(Map<String, dynamic> json) {
    return TripDetailsModel(
      id: json['_id'] ?? '',
      schedule: json['schedule'] ?? '',
      userId: json['userId'] ?? '',
      price: json['price'] ?? 0,
      busNumber: BusNumber.fromJson(json['busNumber'] ?? {}),
      seatNumber: json['seatNumber'] ?? '',
      source: json['source'] ?? '',
      destination: json['destination'] ?? '',
      date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
      time: json['time'] ?? '',
      qrCode: json['qrCode'] ?? '',
      avaiableSeat:
          (json['avaiableSeat'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      status: json['status'] ?? '',
      key: json['key'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
    );
  }
}
