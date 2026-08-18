import 'package:flutter/material.dart';
import '../models/location_model.dart';
import '../models/ride_option_model.dart';
import '../models/ride_model.dart';
import '../services/location_service.dart';
import '../services/ride_service.dart';

class RideController extends ChangeNotifier {
  // Search / location state
  LocationModel? _pickupLocation;
  LocationModel? _destinationLocation;
  List<LocationModel> _searchResults = [];
  bool _isSearching = false;

  // Ride options state
  List<RideOptionModel> _rideOptions = [];
  RideOptionModel? _selectedRideOption;
  double _estimatedDistanceKm = 0;
  bool _isLoadingRides = false;

  // History
  List<RideModel> _rideHistory = [];

  LocationModel? get pickupLocation => _pickupLocation;
  LocationModel? get destinationLocation => _destinationLocation;
  List<LocationModel> get searchResults => _searchResults;
  bool get isSearching => _isSearching;

  List<RideOptionModel> get rideOptions => _rideOptions;
  RideOptionModel? get selectedRideOption => _selectedRideOption;
  double get estimatedDistanceKm => _estimatedDistanceKm;
  bool get isLoadingRides => _isLoadingRides;

  List<RideModel> get rideHistory => _rideHistory;
  List<LocationModel> get savedPlaces => LocationService.savedPlaces();
  List<LocationModel> get recentSearches => LocationService.recentSearches();
  List<LocationModel> get popularPlaces => LocationService.popularPlaces();

  RideController() {
    _rideHistory = RideService.rideHistory();
  }

  void setPickup(LocationModel location) {
    _pickupLocation = location;
    notifyListeners();
  }

  void setDestination(LocationModel location) {
    _destinationLocation = location;
    notifyListeners();
  }

  Future<void> searchLocations(String query) async {
    _isSearching = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 400));
    _searchResults = LocationService.search(query);
    _isSearching = false;
    notifyListeners();
  }

  void clearSearchResults() {
    _searchResults = [];
    notifyListeners();
  }

  Future<void> loadRideOptions() async {
    _isLoadingRides = true;
    _rideOptions = [];
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1100));

    _estimatedDistanceKm = LocationService.estimateDistanceKm(
      _pickupLocation?.title ?? 'Home',
      _destinationLocation?.title ?? 'Destination',
    );
    _rideOptions = RideService.rideOptions();
    _selectedRideOption = _rideOptions.firstWhere((r) => r.isRecommended, orElse: () => _rideOptions.first);
    _isLoadingRides = false;
    notifyListeners();
  }

  void selectRideOption(RideOptionModel option) {
    _selectedRideOption = option;
    notifyListeners();
  }

  double get currentEstimatedFare {
    if (_selectedRideOption == null) return 0;
    return _selectedRideOption!.estimatedFare(_estimatedDistanceKm);
  }

  void resetBookingFlow() {
    _pickupLocation = null;
    _destinationLocation = null;
    _rideOptions = [];
    _selectedRideOption = null;
    _estimatedDistanceKm = 0;
    notifyListeners();
  }
}