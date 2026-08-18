import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'controllers/theme_controller.dart';
import 'controllers/onboarding_controller.dart';
import 'controllers/auth_controller.dart';
import 'controllers/ride_controller.dart';
import 'controllers/booking_controller.dart';
import 'controllers/chat_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RideAIRoot());
}

class RideAIRoot extends StatelessWidget {
  const RideAIRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(create: (_) => OnboardingController()),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => RideController()),
        ChangeNotifierProvider(create: (_) => BookingController()),
        ChangeNotifierProvider(create: (_) => ChatController()),
      ],
      child: const RideAIApp(),
    );
  }
}