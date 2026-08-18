import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/ride_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/shimmer_loader.dart';
import 'widgets/ride_option_card.dart';

class RideSelectionScreen extends StatefulWidget {
  const RideSelectionScreen({super.key});

  @override
  State<RideSelectionScreen> createState() => _RideSelectionScreenState();
}

class _RideSelectionScreenState extends State<RideSelectionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RideController>().loadRideOptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final controller = context.watch<RideController>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Choose a ride', style: AppTextStyles.heading3(textColor)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: Column(
                  children: [
                    _routeRow(
                      icon: Icons.radio_button_checked_rounded,
                      color: AppColors.primaryBlue,
                      text: controller.pickupLocation?.subtitle ?? 'Current location',
                      textColor: textColor,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                      child: Row(
                        children: [
                          Container(width: 2, height: 16, color: secondaryColor.withOpacity(0.3)),
                        ],
                      ),
                    ),
                    _routeRow(
                      icon: Icons.location_on_rounded,
                      color: AppColors.accentPurple,
                      text: controller.destinationLocation?.title ?? 'Destination',
                      textColor: textColor,
                    ),
                  ],
                ),
              ),
            ),
            if (!controller.isLoadingRides && controller.rideOptions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${controller.estimatedDistanceKm.toStringAsFixed(1)} km trip',
                      style: AppTextStyles.caption(secondaryColor),
                    ),
                    Row(
                      children: [
                        Icon(Icons.bolt_rounded, size: 14, color: AppColors.accentTeal),
                        const SizedBox(width: 4),
                        Text('AI-recommended pick highlighted', style: AppTextStyles.caption(AppColors.accentTeal)),
                      ],
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: controller.isLoadingRides
                  ? ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: 4,
                itemBuilder: (_, __) => const RideOptionShimmer(),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                itemCount: controller.rideOptions.length,
                itemBuilder: (context, index) {
                  final option = controller.rideOptions[index];
                  final isSelected = controller.selectedRideOption?.id == option.id;
                  return AnimatedEntranceCard(
                    index: index,
                    child: RideOptionCard(
                      option: option,
                      distanceKm: controller.estimatedDistanceKm,
                      isSelected: isSelected,
                      onTap: () => controller.selectRideOption(option),
                    ),
                  );
                },
              ),
            ),
            if (!controller.isLoadingRides && controller.rideOptions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: GradientButton(
                  label: 'Confirm ${controller.selectedRideOption?.name ?? "Ride"} • ₹${controller.currentEstimatedFare.toStringAsFixed(0)}',
                  icon: Icons.check_circle_rounded,
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.bookingConfirmation),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _routeRow({required IconData icon, required Color color, required String text, required Color textColor}) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text, style: AppTextStyles.body(textColor), maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}