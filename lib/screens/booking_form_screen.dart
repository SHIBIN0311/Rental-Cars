import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/car.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/car_provider.dart';

class BookingFormScreen extends StatefulWidget {
  final Car car;

  const BookingFormScreen({super.key, required this.car});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pickupLocationController = TextEditingController();
  final _returnLocationController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  bool _sameLocation = true;

  @override
  void dispose() {
    _pickupLocationController.dispose();
    _returnLocationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book ${widget.car.displayName}')),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCarSummary(),
                  const SizedBox(height: 24),
                  _buildDateSelection(),
                  const SizedBox(height: 24),
                  _buildLocationSelection(),
                  const SizedBox(height: 24),
                  _buildPriceCalculation(),
                  const SizedBox(height: 24),
                  _buildNotes(),
                  const SizedBox(height: 32),
                  _buildSubmitButton(bookingProvider),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCarSummary() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.directions_car,
                size: 40,
                color: Colors.blue[700],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.car.displayName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.car.typeDisplay} • ${widget.car.transmissionDisplay}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${widget.car.dailyPrice.toStringAsFixed(2)}/day',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rental Period',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDateField('Start Date', _startDate, (date) {
                setState(() {
                  _startDate = date;
                  if (_endDate != null && _endDate!.isBefore(_startDate!)) {
                    _endDate = _startDate;
                  }
                });
              }),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDateField('End Date', _endDate, (date) {
                setState(() {
                  _endDate = date;
                });
              }),
            ),
          ],
        ),
        if (_startDate != null && _endDate != null) ...[
          const SizedBox(height: 8),
          Text(
            'Total days: ${_calculateDays()}',
            style: TextStyle(
              color: Colors.blue[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDateField(
    String label,
    DateTime? date,
    Function(DateTime?) onChanged,
  ) {
    return InkWell(
      onTap: () async {
        final selectedDate = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (selectedDate != null) {
          onChanged(selectedDate);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 20, color: Colors.grey[600]),
                const SizedBox(width: 8),
                Text(
                  date != null
                      ? DateFormat('MMM dd, yyyy').format(date)
                      : 'Select date',
                  style: TextStyle(
                    color: date != null ? Colors.black : Colors.grey[400],
                    fontWeight: date != null
                        ? FontWeight.w500
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Location',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _pickupLocationController,
          decoration: const InputDecoration(
            labelText: 'Pickup Location',
            prefixIcon: Icon(Icons.location_on),
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter pickup location';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Checkbox(
              value: _sameLocation,
              onChanged: (value) {
                setState(() {
                  _sameLocation = value ?? true;
                  if (_sameLocation) {
                    _returnLocationController.text =
                        _pickupLocationController.text;
                  }
                });
              },
            ),
            const Text('Same location for return'),
          ],
        ),
        if (!_sameLocation) ...[
          const SizedBox(height: 12),
          TextFormField(
            controller: _returnLocationController,
            decoration: const InputDecoration(
              labelText: 'Return Location',
              prefixIcon: Icon(Icons.location_on),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter return location';
              }
              return null;
            },
          ),
        ],
      ],
    );
  }

  Widget _buildPriceCalculation() {
    final totalDays = _calculateDays();
    final totalPrice = _calculateTotalPrice();

    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Price Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Daily Rate:'),
                Text('\$${widget.car.dailyPrice.toStringAsFixed(2)}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('Number of Days:'), Text('$totalDays')],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Price:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  '\$${totalPrice.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Additional Notes (Optional)',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _notesController,
          decoration: const InputDecoration(
            labelText: 'Any special requests or notes',
            border: OutlineInputBorder(),
            hintText: 'Enter any additional information...',
          ),
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BookingProvider bookingProvider) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: bookingProvider.isLoading ? null : _handleSubmit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: bookingProvider.isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text(
                'Confirm Booking',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
      ),
    );
  }

  int _calculateDays() {
    if (_startDate == null || _endDate == null) return 0;
    return Booking.calculateDays(_startDate!, _endDate!);
  }

  double _calculateTotalPrice() {
    final days = _calculateDays();
    return Booking.calculateTotalPrice(widget.car.dailyPrice, days);
  }

  void _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select start and end dates')),
      );
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (!authProvider.isAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to make a booking')),
      );
      return;
    }

    final bookingProvider = Provider.of<BookingProvider>(
      context,
      listen: false,
    );

    final carProvider = Provider.of<CarProvider>(context, listen: false);

    await bookingProvider.createBooking(
      userId: authProvider.user!.id,
      car: widget.car,
      startDate: _startDate!,
      endDate: _endDate!,
      pickupLocation: _pickupLocationController.text,
      returnLocation: _sameLocation
          ? _pickupLocationController.text
          : _returnLocationController.text,
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      carProvider: carProvider,
    );

    if (bookingProvider.error == null && mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/booking-confirmation',
        (route) => false,
        arguments: bookingProvider.userBookings.first,
      );
    } else if (bookingProvider.error != null && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(bookingProvider.error!)));
    }
  }
}
