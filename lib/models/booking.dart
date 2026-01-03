import 'package:intl/intl.dart';

enum BookingStatus { pending, confirmed, active, completed, cancelled }

class Booking {
  final String id;
  final String userId;
  final String carId;
  final String carBrand;
  final String carModel;
  final DateTime startDate;
  final DateTime endDate;
  final String pickupLocation;
  final String returnLocation;
  final double dailyPrice;
  final int totalDays;
  final double totalPrice;
  final BookingStatus status;
  final DateTime createdAt;
  final String? notes;

  Booking({
    required this.id,
    required this.userId,
    required this.carId,
    required this.carBrand,
    required this.carModel,
    required this.startDate,
    required this.endDate,
    required this.pickupLocation,
    required this.returnLocation,
    required this.dailyPrice,
    required this.totalDays,
    required this.totalPrice,
    this.status = BookingStatus.pending,
    required this.createdAt,
    this.notes,
  });

  String get carDisplayName => '$carBrand $carModel';
  String get statusDisplay =>
      status.name.toString().split('.').last.toUpperCase();
  String get formattedStartDate => DateFormat('MMM dd, yyyy').format(startDate);
  String get formattedEndDate => DateFormat('MMM dd, yyyy').format(endDate);
  String get formattedCreatedAt => DateFormat('MMM dd, yyyy').format(createdAt);
  String get formattedTotalPrice => '\$${totalPrice.toStringAsFixed(2)}';
  String get formattedDailyPrice => '\$${dailyPrice.toStringAsFixed(2)}';

  static int calculateDays(DateTime startDate, DateTime endDate) {
    return endDate.difference(startDate).inDays + 1;
  }

  static double calculateTotalPrice(double dailyPrice, int days) {
    return dailyPrice * days;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'carId': carId,
      'carBrand': carBrand,
      'carModel': carModel,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'pickupLocation': pickupLocation,
      'returnLocation': returnLocation,
      'dailyPrice': dailyPrice,
      'totalDays': totalDays,
      'totalPrice': totalPrice,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'notes': notes,
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      carId: map['carId'] ?? '',
      carBrand: map['carBrand'] ?? '',
      carModel: map['carModel'] ?? '',
      startDate: DateTime.parse(
        map['startDate'] ?? DateTime.now().toIso8601String(),
      ),
      endDate: DateTime.parse(
        map['endDate'] ?? DateTime.now().toIso8601String(),
      ),
      pickupLocation: map['pickupLocation'] ?? '',
      returnLocation: map['returnLocation'] ?? '',
      dailyPrice: map['dailyPrice']?.toDouble() ?? 0.0,
      totalDays: map['totalDays'] ?? 1,
      totalPrice: map['totalPrice']?.toDouble() ?? 0.0,
      status: map['status'] ?? BookingStatus.pending,
      createdAt: DateTime.parse(
        map['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      notes: map['notes'],
    );
  }

  Booking copyWith({
    String? id,
    String? userId,
    String? carId,
    String? carBrand,
    String? carModel,
    DateTime? startDate,
    DateTime? endDate,
    String? pickupLocation,
    String? returnLocation,
    double? dailyPrice,
    int? totalDays,
    double? totalPrice,
    BookingStatus? status,
    DateTime? createdAt,
    String? notes,
  }) {
    return Booking(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      carId: carId ?? this.carId,
      carBrand: carBrand ?? this.carBrand,
      carModel: carModel ?? this.carModel,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      returnLocation: returnLocation ?? this.returnLocation,
      dailyPrice: dailyPrice ?? this.dailyPrice,
      totalDays: totalDays ?? this.totalDays,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
    );
  }
}
