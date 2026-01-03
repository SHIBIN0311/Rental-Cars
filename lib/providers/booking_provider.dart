import 'package:flutter/foundation.dart';
import '../models/booking.dart';
import '../models/car.dart';
import 'car_provider.dart';

class BookingProvider with ChangeNotifier {
  List<Booking> _bookings = [];
  bool _isLoading = false;
  String? _error;

  List<Booking> get bookings => _bookings;
  List<Booking> get userBookings => _bookings;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> createBooking({
    required String userId,
    required Car car,
    required DateTime startDate,
    required DateTime endDate,
    required String pickupLocation,
    required String returnLocation,
    String? notes,
    CarProvider? carProvider,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (startDate.isAfter(endDate)) {
        throw Exception('Start date must be before end date');
      }

      if (startDate.isBefore(
        DateTime.now().subtract(const Duration(days: 1)),
      )) {
        throw Exception('Start date cannot be in the past');
      }

      final totalDays = Booking.calculateDays(startDate, endDate);
      final totalPrice = Booking.calculateTotalPrice(car.dailyPrice, totalDays);

      final booking = Booking(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: userId,
        carId: car.id,
        carBrand: car.brand,
        carModel: car.model,
        startDate: startDate,
        endDate: endDate,
        pickupLocation: pickupLocation,
        returnLocation: returnLocation,
        dailyPrice: car.dailyPrice,
        totalDays: totalDays,
        totalPrice: totalPrice,
        status: BookingStatus.confirmed,
        createdAt: DateTime.now(),
        notes: notes,
      );

      _bookings.insert(0, booking);

      if (carProvider != null) {
        carProvider.bookCar(car.id);
      }

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateBookingStatus(
    String bookingId,
    BookingStatus status,
  ) async {
    _setLoading(true);
    _error = null;

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _bookings.indexWhere((booking) => booking.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: status);
        notifyListeners();
      } else {
        throw Exception('Booking not found');
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> cancelBooking(
    String bookingId, {
    CarProvider? carProvider,
  }) async {
    _setLoading(true);
    _error = null;

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _bookings.indexWhere((booking) => booking.id == bookingId);
      if (index != -1) {
        final booking = _bookings[index];
        _bookings[index] = booking.copyWith(status: BookingStatus.cancelled);

        // Restore car availability when booking is cancelled
        if (carProvider != null) {
          carProvider.cancelCarBooking(booking.carId);
        }

        notifyListeners();
      } else {
        throw Exception('Booking not found');
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Booking? getBookingById(String id) {
    try {
      return _bookings.firstWhere((booking) => booking.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Booking> getBookingsByStatus(BookingStatus status) {
    return _bookings.where((booking) => booking.status == status).toList();
  }

  List<Booking> getActiveBookings() {
    return _bookings
        .where(
          (booking) =>
              booking.status == BookingStatus.confirmed ||
              booking.status == BookingStatus.active,
        )
        .toList();
  }

  List<Booking> getPastBookings() {
    return _bookings
        .where(
          (booking) =>
              booking.status == BookingStatus.completed ||
              booking.status == BookingStatus.cancelled,
        )
        .toList();
  }

  bool isCarAvailable(String carId, DateTime startDate, DateTime endDate) {
    return !_bookings.any(
      (booking) =>
          booking.carId == carId &&
          (booking.status == BookingStatus.confirmed ||
              booking.status == BookingStatus.active) &&
          !(booking.endDate.isBefore(startDate) ||
              booking.startDate.isAfter(endDate)),
    );
  }

  Future<void> loadUserBookings(String userId) async {
    _setLoading(true);
    _error = null;

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      _bookings = _bookings
          .where((booking) => booking.userId == userId)
          .toList();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearBookings() {
    _bookings.clear();
    notifyListeners();
  }
}
