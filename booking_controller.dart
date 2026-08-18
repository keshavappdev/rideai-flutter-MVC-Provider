import 'package:flutter/material.dart';
import 'dart:math';
import '../models/ride_model.dart';
import '../models/ride_option_model.dart';
import '../models/location_model.dart';

enum ActiveRideStage { searching, driverAssigned, arriving, onTrip, completed }

class BookingController extends ChangeNotifier {
  bool _isConfirming = false;
  RideModel? _confirmedRide;

  ActiveRideStage _activeStage = ActiveRideStage.searching;
  double _tripProgress = 0.0;

  final List<String> _dummyDrivers = ['Rajesh Kumar', 'Sunil Yadav', 'Manoj Tiwari', 'Amit Singh', 'Deepak Sharma'];
  final List<String> _dummyVehicles = ['Honda City, White', 'Maruti Dzire, Silver', 'Toyota Innova, Grey', 'Hyundai Verna, Black'];
  final List<String> _dummyPlates = ['DL 8C AK 4521', 'DL 4C BT 7788', 'UP 16 CD 9012', 'HR 26 BK 1123'];

  bool get isConfirming => _isConfirming;
  RideModel? get confirmedRide => _confirmedRide;
  ActiveRideStage get activeStage => _activeStage;
  double get tripProgress => _tripProgress;

  Future<RideModel> confirmBooking({
    required LocationModel pickup,
    required LocationModel destination,
    required RideOptionModel rideOption,
    required double distanceKm,
    required double fare,
  }) async {
    _isConfirming = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1400));

    final rand = Random();
    final ride = RideModel(
      id: 'r_${DateTime.now().millisecondsSinceEpoch}',
      pickup: pickup.title,
      destination: destination.title,
      rideType: rideOption.name,
      fare: fare,
      distanceKm: distanceKm,
      durationMinutes: (distanceKm * 2).round(),
      dateTime: DateTime.now(),
      status: RideStatus.driverAssigned,
      driverName: _dummyDrivers[rand.nextInt(_dummyDrivers.length)],
      driverRating: (4.5 + rand.nextDouble() * 0.4).toStringAsFixed(1),
      vehicleNumber: _dummyPlates[rand.nextInt(_dummyPlates.length)],
      vehicleModel: _dummyVehicles[rand.nextInt(_dummyVehicles.length)],
      paymentMethod: 'RideAI Wallet',
    );

    _confirmedRide = ride;
    _isConfirming = false;
    _activeStage = ActiveRideStage.searching;
    _tripProgress = 0.0;
    notifyListeners();
    return ride;
  }

  /// Simulates the ride lifecycle progressing automatically for demo purposes.
  Future<void> simulateRideProgress({required VoidCallback onUpdate}) async {
    final stages = [
      ActiveRideStage.driverAssigned,
      ActiveRideStage.arriving,
      ActiveRideStage.onTrip,
      ActiveRideStage.completed,
    ];

    for (final stage in stages) {
      await Future.delayed(const Duration(seconds: 2));
      _activeStage = stage;
      if (stage == ActiveRideStage.onTrip) {
        for (int i = 1; i <= 10; i++) {
          await Future.delayed(const Duration(milliseconds: 300));
          _tripProgress = i / 10;
          notifyListeners();
          onUpdate();
        }
      }
      notifyListeners();
      onUpdate();
    }
  }

  void resetRide() {
    _confirmedRide = null;
    _activeStage = ActiveRideStage.searching;
    _tripProgress = 0.0;
    notifyListeners();
  }
}