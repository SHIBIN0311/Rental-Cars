enum CarType { sedan, suv, hatchback, convertible, coupe, truck, van }

enum Transmission { manual, automatic }

enum FuelType { gasoline, diesel, electric, hybrid }

class Car {
  final String id;
  final String brand;
  final String model;
  final int year;
  final CarType type;
  final Transmission transmission;
  final FuelType fuelType;
  final int seats;
  final double dailyPrice;
  final String imageUrl;
  final bool available;
  final List<String> features;
  final double rating;
  final int reviewCount;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.type,
    required this.transmission,
    required this.fuelType,
    required this.seats,
    required this.dailyPrice,
    required this.imageUrl,
    this.available = true,
    this.features = const [],
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  String get displayName => '$brand $model $year';
  String get typeDisplay => type.name.toString().split('.').last.toUpperCase();
  String get transmissionDisplay =>
      transmission.name.toString().split('.').last.toUpperCase();
  String get fuelTypeDisplay =>
      fuelType.name.toString().split('.').last.toUpperCase();

  Car copyWith({
    String? id,
    String? brand,
    String? model,
    int? year,
    CarType? type,
    Transmission? transmission,
    FuelType? fuelType,
    int? seats,
    double? dailyPrice,
    String? imageUrl,
    bool? available,
    List<String>? features,
    double? rating,
    int? reviewCount,
  }) {
    return Car(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      type: type ?? this.type,
      transmission: transmission ?? this.transmission,
      fuelType: fuelType ?? this.fuelType,
      seats: seats ?? this.seats,
      dailyPrice: dailyPrice ?? this.dailyPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      available: available ?? this.available,
      features: features ?? this.features,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'type': type,
      'transmission': transmission,
      'fuelType': fuelType,
      'seats': seats,
      'dailyPrice': dailyPrice,
      'imageUrl': imageUrl,
      'available': available,
      'features': features,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map['id'] ?? '',
      brand: map['brand'] ?? '',
      model: map['model'] ?? '',
      year: map['year'] ?? 0,
      type: map['type'] ?? CarType.sedan,
      transmission: map['transmission'] ?? Transmission.manual,
      fuelType: map['fuelType'] ?? FuelType.gasoline,
      seats: map['seats'] ?? 4,
      dailyPrice: map['dailyPrice']?.toDouble() ?? 0.0,
      imageUrl: map['imageUrl'] ?? '',
      available: map['available'] ?? true,
      features: List<String>.from(map['features'] ?? []),
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
    );
  }
}
