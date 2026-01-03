import 'package:flutter/foundation.dart';
import '../models/car.dart';

class CarProvider with ChangeNotifier {
  List<Car> _cars = [];
  bool _isLoading = false;
  String? _error;

  List<Car> get cars => _cars;
  List<Car> get availableCars => _cars.where((car) => car.available).toList();
  bool get isLoading => _isLoading;
  String? get error => _error;

  CarProvider() {
    _loadMockCars();
  }

  Future<void> _loadMockCars() async {
    _setLoading(true);
    _error = null;

    try {
      await Future.delayed(const Duration(seconds: 1));

      _cars = [
        Car(
          id: '1',
          brand: 'Toyota',
          model: 'Camry',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 45.0,
          imageUrl:
              'https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=Toyota+Camry',
          available: true,
          features: [
            'Bluetooth',
            'Cruise Control',
            'Backup Camera',
            'USB Port',
          ],
          rating: 4.5,
          reviewCount: 128,
        ),
        Car(
          id: '2',
          brand: 'Honda',
          model: 'CR-V',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 65.0,
          imageUrl:
              'https://via.placeholder.com/300x200/2196F3/FFFFFF?text=Honda+CR-V',
          available: true,
          features: [
            'Bluetooth',
            'Cruise Control',
            'Backup Camera',
            'Apple CarPlay',
            'Android Auto',
          ],
          rating: 4.7,
          reviewCount: 95,
        ),
        Car(
          id: '3',
          brand: 'Tesla',
          model: 'Model 3',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.electric,
          seats: 5,
          dailyPrice: 85.0,
          imageUrl:
              'https://via.placeholder.com/300x200/9C27B0/FFFFFF?text=Tesla+Model+3',
          available: true,
          features: [
            'Autopilot',
            'Touchscreen Display',
            'Premium Audio',
            'Supercharger Access',
          ],
          rating: 4.8,
          reviewCount: 203,
        ),
        Car(
          id: '4',
          brand: 'Ford',
          model: 'Mustang',
          year: 2023,
          type: CarType.convertible,
          transmission: Transmission.manual,
          fuelType: FuelType.gasoline,
          seats: 4,
          dailyPrice: 95.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FF5722/FFFFFF?text=Ford+Mustang',
          available: false,
          features: [
            'Leather Seats',
            'Premium Sound',
            'Sport Mode',
            'LED Lights',
          ],
          rating: 4.6,
          reviewCount: 67,
        ),
        Car(
          id: '5',
          brand: 'BMW',
          model: 'X5',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 120.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FF9800/FFFFFF?text=BMW+X5',
          available: true,
          features: [
            'Navigation',
            'Leather Interior',
            'Panoramic Roof',
            'Parking Assist',
          ],
          rating: 4.9,
          reviewCount: 156,
        ),
        Car(
          id: '6',
          brand: 'Chevrolet',
          model: 'Malibu',
          year: 2022,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 40.0,
          imageUrl:
              'https://via.placeholder.com/300x200/607D8B/FFFFFF?text=Chevrolet+Malibu',
          available: true,
          features: ['Bluetooth', 'Cruise Control', 'OnStar', 'Teen Driver'],
          rating: 4.2,
          reviewCount: 89,
        ),
        Car(
          id: '7',
          brand: 'Nissan',
          model: 'Rogue',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 55.0,
          imageUrl:
              'https://via.placeholder.com/300x200/795548/FFFFFF?text=Nissan+Rogue',
          available: true,
          features: [
            'Apple CarPlay',
            'Android Auto',
            'Blind Spot Warning',
            'Rear Cross Traffic Alert',
          ],
          rating: 4.4,
          reviewCount: 112,
        ),
        Car(
          id: '8',
          brand: 'Mercedes-Benz',
          model: 'C-Class',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 110.0,
          imageUrl:
              'https://via.placeholder.com/300x200/3F51B5/FFFFFF?text=Mercedes+C-Class',
          available: true,
          features: [
            'MBUX System',
            'Burmester Audio',
            'Ambient Lighting',
            'Driver Assistance',
          ],
          rating: 4.7,
          reviewCount: 143,
        ),
        Car(
          id: '9',
          brand: 'Audi',
          model: 'Q7',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 130.0,
          imageUrl:
              'https://via.placeholder.com/300x200/009688/FFFFFF?text=Audi+Q7',
          available: true,
          features: [
            'Quattro All-Wheel Drive',
            'Virtual Cockpit',
            'Bang & Olufsen Sound',
            'Adaptive Air Suspension',
          ],
          rating: 4.8,
          reviewCount: 98,
        ),
        Car(
          id: '10',
          brand: 'Mazda',
          model: 'CX-5',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 50.0,
          imageUrl:
              'https://via.placeholder.com/300x200/E91E63/FFFFFF?text=Mazda+CX-5',
          available: true,
          features: [
            'Apple CarPlay',
            'Android Auto',
            'Adaptive Cruise Control',
            'Lane Keep Assist',
          ],
          rating: 4.5,
          reviewCount: 167,
        ),
        Car(
          id: '11',
          brand: 'Hyundai',
          model: 'Elantra',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 35.0,
          imageUrl:
              'https://via.placeholder.com/300x200/9E9E9E/FFFFFF?text=Hyundai+Elantra',
          available: true,
          features: [
            'Wireless Charging',
            'BlueLink',
            'SmartSense Safety',
            'Heated Seats',
          ],
          rating: 4.3,
          reviewCount: 134,
        ),
        Car(
          id: '12',
          brand: 'Porsche',
          model: '911',
          year: 2023,
          type: CarType.coupe,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 4,
          dailyPrice: 200.0,
          imageUrl:
              'https://via.placeholder.com/300x200/000000/FFFFFF?text=Porsche+911',
          available: true,
          features: [
            'Sport Chrono Package',
            'PASM Suspension',
            'Bose Sound System',
            'Adaptive Sport Seats',
          ],
          rating: 4.9,
          reviewCount: 76,
        ),
        Car(
          id: '13',
          brand: 'Kia',
          model: 'Sportage',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 42.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FFC107/000000?text=Kia+Sportage',
          available: true,
          features: [
            'Harman Kardon Audio',
            'Smart Cruise Control',
            'Highway Driving Assist',
            '360° Camera',
          ],
          rating: 4.4,
          reviewCount: 189,
        ),
        Car(
          id: '14',
          brand: 'Volkswagen',
          model: 'Golf',
          year: 2023,
          type: CarType.hatchback,
          transmission: Transmission.manual,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 38.0,
          imageUrl:
              'https://via.placeholder.com/300x200/4CAF50/FFFFFF?text=VW+Golf',
          available: true,
          features: [
            'Digital Cockpit',
            'Wireless Charging',
            'Adaptive Cruise Control',
            'Lane Assist',
          ],
          rating: 4.2,
          reviewCount: 145,
        ),
        Car(
          id: '15',
          brand: 'Lexus',
          model: 'RX 350',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 95.0,
          imageUrl:
              'https://via.placeholder.com/300x200/795548/FFFFFF?text=Lexus+RX+350',
          available: false,
          features: [
            'Mark Levinson Audio',
            'Lexus Safety System+',
            'Panoramic Roof',
            'Heated & Ventilated Seats',
          ],
          rating: 4.6,
          reviewCount: 121,
        ),
        Car(
          id: '16',
          brand: 'Subaru',
          model: 'Outback',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 48.0,
          imageUrl:
              'https://via.placeholder.com/300x200/006400/FFFFFF?text=Subaru+Outback',
          available: true,
          features: [
            'Symmetrical All-Wheel Drive',
            'EyeSight Safety System',
            'Roof Rails',
            'X-Mode for Off-Road',
          ],
          rating: 4.4,
          reviewCount: 198,
        ),
        Car(
          id: '17',
          brand: 'Jaguar',
          model: 'F-PACE',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 105.0,
          imageUrl:
              'https://via.placeholder.com/300x200/1E3A8A/FFFFFF?text=Jaguar+F-PACE',
          available: true,
          features: [
            'InControl Touch Pro',
            'Meridian Audio',
            'All Surface Progress Control',
            'Configurable Dynamics',
          ],
          rating: 4.5,
          reviewCount: 87,
        ),
        Car(
          id: '18',
          brand: 'Mini',
          model: 'Cooper',
          year: 2023,
          type: CarType.hatchback,
          transmission: Transmission.manual,
          fuelType: FuelType.gasoline,
          seats: 4,
          dailyPrice: 45.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FF6B35/FFFFFF?text=Mini+Cooper',
          available: true,
          features: [
            'Digital Instrument Cluster',
            'Harman Kardon Sound',
            'LED Headlights',
            'Parking Assistant',
          ],
          rating: 4.3,
          reviewCount: 156,
        ),
        Car(
          id: '19',
          brand: 'Volvo',
          model: 'XC60',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 75.0,
          imageUrl:
              'https://via.placeholder.com/300x200/003D7A/FFFFFF?text=Volvo+XC60',
          available: true,
          features: [
            'City Safety System',
            'Sensus Navigation',
            'Bowers & Wilkins Audio',
            'Pilot Assist',
          ],
          rating: 4.7,
          reviewCount: 134,
        ),
        Car(
          id: '20',
          brand: 'Genesis',
          model: 'G80',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 68.0,
          imageUrl:
              'https://via.placeholder.com/300x200/000000/FFFFFF?text=Genesis+G80',
          available: true,
          features: [
            'Lexicon Audio System',
            'Highway Driving Assist II',
            'Smart Parking Assist',
            'Digital Key',
          ],
          rating: 4.6,
          reviewCount: 92,
        ),
        Car(
          id: '21',
          brand: 'Alfa Romeo',
          model: 'Stelvio',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 58.0,
          imageUrl:
              'https://via.placeholder.com/300x200/9B0000/FFFFFF?text=Alfa+Romeo+Stelvio',
          available: true,
          features: [
            'Alfa DNA Drive Modes',
            'Harman Kardon Audio',
            'Forward Collision Warning',
            'Adaptive Cruise Control',
          ],
          rating: 4.4,
          reviewCount: 78,
        ),
        Car(
          id: '22',
          brand: 'Infiniti',
          model: 'Q50',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 52.0,
          imageUrl:
              'https://via.placeholder.com/300x200/1C1C1C/FFFFFF?text=Infiniti+Q50',
          available: true,
          features: [
            'Bose Performance Audio',
            'Direct Adaptive Steering',
            'Around View Monitor',
            'Intelligent Cruise Control',
          ],
          rating: 4.2,
          reviewCount: 103,
        ),
        Car(
          id: '23',
          brand: 'Lincoln',
          model: 'Navigator',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 8,
          dailyPrice: 140.0,
          imageUrl:
              'https://via.placeholder.com/300x200/8B0000/FFFFFF?text=Lincoln+Navigator',
          available: true,
          features: [
            'Perfect Position Seats',
            'Revel Audio System',
            'Panoramic Vista Roof',
            'Adaptive Suspension',
          ],
          rating: 4.8,
          reviewCount: 64,
        ),
        Car(
          id: '24',
          brand: 'Acura',
          model: 'RDX',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 56.0,
          imageUrl:
              'https://via.placeholder.com/300x200/DC143C/FFFFFF?text=Acura+RDX',
          available: true,
          features: [
            'ELS Studio Audio',
            'Jewel Eye LED Lights',
            'AcuraWatch Safety',
            'Precision All-Wheel Steer',
          ],
          rating: 4.5,
          reviewCount: 145,
        ),
        Car(
          id: '25',
          brand: 'Maserati',
          model: 'Levante',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 165.0,
          imageUrl:
              'https://via.placeholder.com/300x200/0047AB/FFFFFF?text=Maserati+Levante',
          available: false,
          features: [
            'Bowers & Wilkins Audio',
            'Skyhook Suspension',
            'Adaptive Cruise Control',
            'Premium Leather Interior',
          ],
          rating: 4.7,
          reviewCount: 52,
        ),
        Car(
          id: '26',
          brand: 'Toyota',
          model: 'RAV4',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 55.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FF0000/FFFFFF?text=Toyota+RAV4',
          available: true,
          features: [
            'Toyota Safety Sense',
            'Apple CarPlay',
            'Android Auto',
            'All-Wheel Drive',
          ],
          rating: 4.5,
          reviewCount: 234,
        ),
        Car(
          id: '27',
          brand: 'Honda',
          model: 'Accord',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 42.0,
          imageUrl:
              'https://via.placeholder.com/300x200/808080/FFFFFF?text=Honda+Accord',
          available: true,
          features: [
            'Honda Sensing Safety',
            'Wireless Charging',
            'Moonroof',
            'Heated Seats',
          ],
          rating: 4.4,
          reviewCount: 189,
        ),
        Car(
          id: '28',
          brand: 'BMW',
          model: '3 Series',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 85.0,
          imageUrl:
              'https://via.placeholder.com/300x200/0066CC/FFFFFF?text=BMW+3+Series',
          available: true,
          features: [
            'iDrive System',
            'Harman Kardon Audio',
            'Driving Assistant',
            'Sport Mode',
          ],
          rating: 4.6,
          reviewCount: 167,
        ),
        Car(
          id: '29',
          brand: 'Mercedes-Benz',
          model: 'GLE',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 125.0,
          imageUrl:
              'https://via.placeholder.com/300x200/000000/FFFFFF?text=Mercedes+GLE',
          available: true,
          features: [
            'MBUX System',
            'Air Balance Package',
            'E-Active Body Control',
            'Burmeister Audio',
          ],
          rating: 4.8,
          reviewCount: 143,
        ),
        Car(
          id: '30',
          brand: 'Ford',
          model: 'Explorer',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 7,
          dailyPrice: 70.0,
          imageUrl:
              'https://via.placeholder.com/300x200/003399/FFFFFF?text=Ford+Explorer',
          available: true,
          features: [
            'Ford Co-Pilot360',
            'SYNC 3 Infotainment',
            'Panoramic Vista Roof',
            'Tri-Zone Climate Control',
          ],
          rating: 4.3,
          reviewCount: 198,
        ),
        Car(
          id: '31',
          brand: 'Chevrolet',
          model: 'Tahoe',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 8,
          dailyPrice: 95.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FFD700/000000?text=Chevy+Tahoe',
          available: true,
          features: [
            'Chevrolet Infotainment System',
            'Driver Information Center',
            'Power-Release Fold-Down Seats',
            'Hitch Guidance',
          ],
          rating: 4.4,
          reviewCount: 156,
        ),
        Car(
          id: '32',
          brand: 'Nissan',
          model: 'Altima',
          year: 2023,
          type: CarType.sedan,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 5,
          dailyPrice: 38.0,
          imageUrl:
              'https://via.placeholder.com/300x200/FF6600/FFFFFF?text=Nissan+Altima',
          available: true,
          features: [
            'Nissan Safety Shield',
            'Apple CarPlay',
            'Android Auto',
            'Intelligent Around View Monitor',
          ],
          rating: 4.2,
          reviewCount: 212,
        ),
        Car(
          id: '33',
          brand: 'Jeep',
          model: 'Wrangler',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.manual,
          fuelType: FuelType.gasoline,
          seats: 4,
          dailyPrice: 65.0,
          imageUrl:
              'https://via.placeholder.com/300x200/228B22/FFFFFF?text=Jeep+Wrangler',
          available: true,
          features: [
            'Command-Trac 4x4 System',
            'Uconnect Infotainment',
            'Removable Roof Panels',
            'Trail Rated Badges',
          ],
          rating: 4.6,
          reviewCount: 178,
        ),
        Car(
          id: '34',
          brand: 'Cadillac',
          model: 'Escalade',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.gasoline,
          seats: 8,
          dailyPrice: 150.0,
          imageUrl:
              'https://via.placeholder.com/300x200/800020/FFFFFF?text=Cadillac+Escalade',
          available: true,
          features: [
            'Super Cruise Driver Assistance',
            'AKG Studio Audio',
            'OLED Digital Cluster',
            'Night Vision',
          ],
          rating: 4.7,
          reviewCount: 89,
        ),
        Car(
          id: '35',
          brand: 'Tesla',
          model: 'Model Y',
          year: 2023,
          type: CarType.suv,
          transmission: Transmission.automatic,
          fuelType: FuelType.electric,
          seats: 7,
          dailyPrice: 110.0,
          imageUrl:
              'https://via.placeholder.com/300x200/1E1E1E/FFFFFF?text=Tesla+Model+Y',
          available: true,
          features: [
            'Autopilot',
            'Full Self-Driving Capability',
            'Premium Audio',
            'Glass Roof',
          ],
          rating: 4.8,
          reviewCount: 267,
        ),
      ];

      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> refreshCars() async {
    await _loadMockCars();
  }

  Car? getCarById(String id) {
    try {
      return _cars.firstWhere((car) => car.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Car> getCarsByType(CarType type) {
    return _cars.where((car) => car.type == type && car.available).toList();
  }

  List<Car> searchCars(String query) {
    if (query.isEmpty) return availableCars;

    final lowercaseQuery = query.toLowerCase();
    return availableCars
        .where(
          (car) =>
              car.brand.toLowerCase().contains(lowercaseQuery) ||
              car.model.toLowerCase().contains(lowercaseQuery) ||
              car.displayName.toLowerCase().contains(lowercaseQuery),
        )
        .toList();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void updateCarAvailability(String carId, bool isAvailable) {
    final index = _cars.indexWhere((car) => car.id == carId);
    if (index != -1) {
      _cars[index] = _cars[index].copyWith(available: isAvailable);
      notifyListeners();
    }
  }

  void bookCar(String carId) {
    updateCarAvailability(carId, false);
  }

  void cancelCarBooking(String carId) {
    updateCarAvailability(carId, true);
  }

  bool isCarBooked(String carId) {
    final car = getCarById(carId);
    return car?.available == false;
  }
}
