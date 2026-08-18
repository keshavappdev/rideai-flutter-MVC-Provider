import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/booking_controller.dart';
import '../../controllers/ride_controller.dart';
import '../../models/location_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    final rideController = context.watch<RideController>();
    final bookingController = context.watch<BookingController>();

    final pickup = rideController.pickupLocation ??
        LocationModel(id: 'p', title: 'Home', subtitle: 'Current location', category: 'home', lat: 0, lng: 0);
    final destination = rideController.destinationLocation ??
        LocationModel(id: 'd', title: 'Destination', subtitle: '-', category: 'popular', lat: 0, lng: 0);
    final option = rideController.selectedRideOption;
    final fare = rideController.currentEstimatedFare;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: Text('Confirm Booking', style: AppTextStyles.heading3(textColor)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Trip Route', style: AppTextStyles.heading3(textColor)),
                          const SizedBox(height: 16),
                          _routeRow(Icons.radio_button_checked_rounded, AppColors.primaryBlue, pickup.subtitle, textColor),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                            child: Container(width: 2, height: 20, color: secondaryColor.withOpacity(0.3)),
                          ),
                          _routeRow(Icons.location_on_rounded, AppColors.accentPurple, destination.title, textColor),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    GlassCard(
                      child: Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              gradient: AppColors.tealGradient,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(option?.icon ?? Icons.directions_car_rounded, color: Colors.white),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option?.name ?? 'RideGo', style: AppTextStyles.bodyBold(textColor)),
                                Text('${rideController.estimatedDistanceKm.toStringAsFixed(1)} km trip', style: AppTextStyles.caption(secondaryColor)),
                              ],
                            ),
                          ),
                          Text('₹${fare.toStringAsFixed(0)}', style: AppTextStyles.heading3(textColor)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Payment Method', style: AppTextStyles.heading3(textColor)),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.account_balance_wallet_rounded, color: AppColors.success, size: 20),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('RideAI Wallet', style: AppTextStyles.bodyBold(textColor)),
                                    Text('Balance: ₹2,450.00', style: AppTextStyles.caption(secondaryColor)),
                                  ],
                                ),
                              ),
                              Icon(Icons.check_circle_rounded, color: AppColors.success),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    GlassCard(
                      child: Row(
                        children: [
                          Icon(Icons.auto_awesome_rounded, color: AppColors.accentPurple, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'AI Tip: This route is 12% cheaper right now compared to peak hours.',
                              style: AppTextStyles.caption(secondaryColor),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              GradientButton(
                label: bookingController.isConfirming ? 'Confirming...' : 'Confirm & Book Ride',
                icon: Icons.check_circle_rounded,
                isLoading: bookingController.isConfirming,
                onPressed: () async {
                  await context.read<BookingController>().confirmBooking(
                    pickup: pickup,
                    destination: destination,
                    rideOption: option!,
                    distanceKm: rideController.estimatedDistanceKm,
                    fare: fare,
                  );
                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, AppRoutes.activeRide);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _routeRow(IconData icon, Color color, String text, Color textColor) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: AppTextStyles.body(textColor))),
      ],
    );
  }
}