import 'package:flutter/material.dart';

class RideOptionModel {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final double basePrice;
  final double pricePerKm;
  final int etaMinutes;
  final int capacity;
  final bool isRecommended;
  final bool isEcoFriendly;
  final double surgeMultiplier;

  RideOptionModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.basePrice,
    required this.pricePerKm,
    required this.etaMinutes,
    required this.capacity,
    this.isRecommended = false,
    this.isEcoFriendly = false,
    this.surgeMultiplier = 1.0,
  });

  double estimatedFare(double distanceKm) {
    return (basePrice + (pricePerKm * distanceKm)) * surgeMultiplier;
  }
}