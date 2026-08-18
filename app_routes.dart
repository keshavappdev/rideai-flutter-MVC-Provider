import 'package:flutter/material.dart';

import '../views/splash/splash_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import '../views/home/home_screen.dart';
import '../views/search/search_screen.dart';
import '../views/ride_selection/ride_selection_screen.dart';
import '../views/booking/booking_confirmation_screen.dart';
import '../views/active_ride/active_ride_screen.dart';
import '../views/history/ride_history_screen.dart';
import '../views/history/ride_detail_screen.dart';
import '../views/profile/profile_screen.dart';
import '../views/chat/ai_chat_screen.dart';
import '../models/ride_model.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String search = '/search';
  static const String rideSelection = '/ride-selection';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String activeRide = '/active-ride';
  static const String rideHistory = '/ride-history';
  static const String rideDetail = '/ride-detail';
  static const String profile = '/profile';
  static const String aiChat = '/ai-chat';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fadeRoute(const SplashScreen());
      case onboarding:
        return _fadeRoute(const OnboardingScreen());
      case home:
        return _fadeRoute(const HomeScreen());
      case search:
        return _slideUpRoute(const SearchScreen());
      case rideSelection:
        return _slideUpRoute(const RideSelectionScreen());
      case bookingConfirmation:
        return _slideUpRoute(const BookingConfirmationScreen());
      case activeRide:
        return _fadeRoute(const ActiveRideScreen());
      case rideHistory:
        return _slideRoute(const RideHistoryScreen());
      case rideDetail:
        final ride = settings.arguments as RideModel;
        return _slideRoute(RideDetailScreen(ride: ride));
      case profile:
        return _slideRoute(const ProfileScreen());
      case aiChat:
        return _slideUpRoute(const AIChatScreen());
      default:
        return _fadeRoute(const SplashScreen());
    }
  }

  static Route _fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }

  static Route _slideRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }

  static Route _slideUpRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, __) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 380),
    );
  }
}