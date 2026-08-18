import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../models/ride_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/status_badge.dart';

class RideDetailScreen extends StatelessWidget {
  final RideModel ride;
  const RideDetailScreen({super.key, required this.ride});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: Text('Ride Details', style: AppTextStyles.heading3(textColor)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(ride.rideType, style: AppTextStyles.heading3(Colors.white)),
                      StatusBadge(status: ride.status),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text('₹${ride.fare.toStringAsFixed(0)}', style: AppTextStyles.heading1(Colors.white).copyWith(fontSize: 36)),
                  const SizedBox(height: 4),
                  Text(
                    '${ride.dateTime.day}/${ride.dateTime.month}/${ride.dateTime.year} • ${_formatTime(ride.dateTime)}',
                    style: AppTextStyles.caption(Colors.white.withOpacity(0.85)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Trip Route', style: AppTextStyles.heading3(textColor)),
                  const SizedBox(height: 16),
                  _routeRow(Icons.radio_button_checked_rounded, AppColors.primaryBlue, ride.pickup, textColor),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                    child: Container(width: 2, height: 20, color: secondaryColor.withOpacity(0.3)),
                  ),
                  _routeRow(Icons.location_on_rounded, AppColors.accentPurple, ride.destination, textColor),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _statColumn('Distance', '${ride.distanceKm.toStringAsFixed(1)} km', textColor, secondaryColor),
                      _statColumn('Duration', '${ride.durationMinutes} min', textColor, secondaryColor),
                      _statColumn('Payment', ride.paymentMethod, textColor, secondaryColor),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (ride.status == RideStatus.completed)
              GlassCard(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.primaryBlue,
                      child: Text(
                        ride.driverName.split(' ').map((e) => e[0]).take(2).join(),
                        style: AppTextStyles.bodyBold(Colors.white),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ride.driverName, style: AppTextStyles.bodyBold(textColor)),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, size: 14, color: AppColors.warning),
                              const SizedBox(width: 2),
                              Text(ride.driverRating, style: AppTextStyles.caption(secondaryColor)),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text('${ride.vehicleModel} • ${ride.vehicleNumber}', style: AppTextStyles.caption(secondaryColor)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            GlassCard(
              child: Row(
                children: [
                  Icon(Icons.receipt_long_rounded, color: AppColors.accentPurple, size: 20),
                  const SizedBox(width: 10),
                  Text('Fare Breakdown', style: AppTextStyles.bodyBold(textColor)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            GlassCard(
              child: Column(
                children: [
                  _fareRow('Base fare', ride.fare * 0.35, textColor, secondaryColor),
                  const SizedBox(height: 10),
                  _fareRow('Distance charge', ride.fare * 0.55, textColor, secondaryColor),
                  const SizedBox(height: 10),
                  _fareRow('Taxes & fees', ride.fare * 0.10, textColor, secondaryColor),
                  const Divider(height: 24),
                  _fareRow('Total', ride.fare, textColor, textColor, isBold: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${dt.minute.toString().padLeft(2, '0')} $period';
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

  Widget _statColumn(String label, String value, Color textColor, Color secondaryColor) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.bodyBold(textColor)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption(secondaryColor)),
      ],
    );
  }

  Widget _fareRow(String label, double amount, Color labelColor, Color valueColor, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: isBold ? AppTextStyles.bodyBold(labelColor) : AppTextStyles.body(labelColor)),
        Text(
          '₹${amount.toStringAsFixed(0)}',
          style: isBold ? AppTextStyles.heading3(valueColor) : AppTextStyles.body(valueColor),
        ),
      ],
    );
  }
}