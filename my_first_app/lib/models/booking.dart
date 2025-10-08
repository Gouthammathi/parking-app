class Booking {
  final String id;
  final String parkingSpotId;
  final String parkingSpotName;
  final String address;
  final DateTime startTime;
  final DateTime endTime;
  final double totalAmount;
  final BookingStatus status;
  final String vehicleNumber;

  Booking({
    required this.id,
    required this.parkingSpotId,
    required this.parkingSpotName,
    required this.address,
    required this.startTime,
    required this.endTime,
    required this.totalAmount,
    required this.status,
    required this.vehicleNumber,
  });

  Duration get duration => endTime.difference(startTime);

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? '',
      parkingSpotId: json['parkingSpotId'] ?? '',
      parkingSpotName: json['parkingSpotName'] ?? '',
      address: json['address'] ?? '',
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      totalAmount: (json['totalAmount'] ?? 0.0).toDouble(),
      status: BookingStatus.values.firstWhere(
        (e) => e.toString() == 'BookingStatus.${json['status']}',
        orElse: () => BookingStatus.pending,
      ),
      vehicleNumber: json['vehicleNumber'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parkingSpotId': parkingSpotId,
      'parkingSpotName': parkingSpotName,
      'address': address,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'totalAmount': totalAmount,
      'status': status.toString().split('.').last,
      'vehicleNumber': vehicleNumber,
    };
  }
}

enum BookingStatus {
  pending,
  confirmed,
  active,
  completed,
  cancelled,
}

