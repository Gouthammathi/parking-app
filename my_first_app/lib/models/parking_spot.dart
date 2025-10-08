class ParkingSpot {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final double pricePerHour;
  final int totalSpots;
  final int availableSpots;
  final double rating;
  final double distance;
  final List<String> amenities;
  final String imageUrl;
  final bool isFavorite;

  ParkingSpot({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.pricePerHour,
    required this.totalSpots,
    required this.availableSpots,
    required this.rating,
    required this.distance,
    required this.amenities,
    required this.imageUrl,
    this.isFavorite = false,
  });

  factory ParkingSpot.fromJson(Map<String, dynamic> json) {
    return ParkingSpot(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      pricePerHour: (json['pricePerHour'] ?? 0.0).toDouble(),
      totalSpots: json['totalSpots'] ?? 0,
      availableSpots: json['availableSpots'] ?? 0,
      rating: (json['rating'] ?? 0.0).toDouble(),
      distance: (json['distance'] ?? 0.0).toDouble(),
      amenities: List<String>.from(json['amenities'] ?? []),
      imageUrl: json['imageUrl'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'pricePerHour': pricePerHour,
      'totalSpots': totalSpots,
      'availableSpots': availableSpots,
      'rating': rating,
      'distance': distance,
      'amenities': amenities,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
    };
  }

  ParkingSpot copyWith({
    String? id,
    String? name,
    String? address,
    double? latitude,
    double? longitude,
    double? pricePerHour,
    int? totalSpots,
    int? availableSpots,
    double? rating,
    double? distance,
    List<String>? amenities,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return ParkingSpot(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      pricePerHour: pricePerHour ?? this.pricePerHour,
      totalSpots: totalSpots ?? this.totalSpots,
      availableSpots: availableSpots ?? this.availableSpots,
      rating: rating ?? this.rating,
      distance: distance ?? this.distance,
      amenities: amenities ?? this.amenities,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

