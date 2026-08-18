enum RideStatus { requested, driverAssigned, ongoing, completed, cancelled }

class RideModel {
  final String id;
  final String pickup;
  final String destination;
  final String rideType;
  final double fare;
  final double distanceKm;
  final int durationMinutes;
  final DateTime dateTime;
  final RideStatus status;
  final String driverName;
  final String driverRating;
  final String vehicleNumber;
  final String vehicleModel;
  final String paymentMethod;

  RideModel({
    required this.id,
    required this.pickup,
    required this.destination,
    required this.rideType,
    required this.fare,
    required this.distanceKm,
    required this.durationMinutes,
    required this.dateTime,
    required this.status,
    required this.driverName,
    required this.driverRating,
    required this.vehicleNumber,
    required this.vehicleModel,
    required this.paymentMethod,
  });
}