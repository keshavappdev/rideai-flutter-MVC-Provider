import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Core brand palette — soft blue / purple / teal
  static const Color primaryBlue = Color(0xFF4A6CF7);
  static const Color accentPurple = Color(0xFF8B5CF6);
  static const Color accentTeal = Color(0xFF14B8A6);

  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE7E9F3);

  static const Color darkBg = Color(0xFF11121A);
  static const Color darkSurface = Color(0xFF181A24);
  static const Color darkCard = Color(0xFF1E2130);
  static const Color darkBorder = Color(0xFF2A2D3D);

  static const Color textPrimaryLight = Color(0xFF1B1D28);
  static const Color textSecondaryLight = Color(0xFF6B7086);
  static const Color textPrimaryDark = Color(0xFFF3F4FA);
  static const Color textSecondaryDark = Color(0xFF9A9DB5);

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, accentPurple],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient tealGradient = LinearGradient(
    colors: [accentTeal, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}