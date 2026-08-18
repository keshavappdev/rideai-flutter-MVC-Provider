import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/booking_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class ActiveRideScreen extends StatefulWidget {
  const ActiveRideScreen({super.key});

  @override
  State<ActiveRideScreen> createState() => _ActiveRideScreenState();
}

class _ActiveRideScreenState extends State<ActiveRideScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BookingController>().simulateRideProgress(onUpdate: () {
        if (mounted) setState(() {});
      });
    });
  }

  String _stageLabel(ActiveRideStage stage) {
    switch (stage) {
      case ActiveRideStage.searching:
        return 'Finding your driver...';
      case ActiveRideStage.driverAssigned:
        return 'Driver assigned!';
      case ActiveRideStage.arriving:
        return 'Driver is arriving';
      case ActiveRideStage.onTrip:
        return 'On the way to destination';
      case ActiveRideStage.completed:
        return 'You have arrived!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    final booking = context.watch<BookingController>();
    final ride = booking.confirmedRide;
    final stage = booking.activeStage;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ...List.generate(3, (i) => _PulsingRing(delay: i * 700)),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: Icon(
                        stage == ActiveRideStage.completed ? Icons.flag_rounded : Icons.local_taxi_rounded,
                        color: AppColors.primaryBlue,
                        size: 34,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 20,
                      child: IconButton(
                        style: IconButton.styleFrom(backgroundColor: Colors.white.withOpacity(0.2)),
                        icon: const Icon(Icons.close_rounded, color: Colors.white),
                        onPressed: () => Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        _stageLabel(stage),
                        key: ValueKey(stage),
                        style: AppTextStyles.heading2(textColor),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      stage == ActiveRideStage.onTrip
                          ? '${(booking.tripProgress * 100).toStringAsFixed(0)}% of trip completed'
                          : 'Sit back and relax',
                      style: AppTextStyles.body(secondaryColor),
                    ),
                    const SizedBox(height: 16),
                    if (stage == ActiveRideStage.onTrip)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: booking.tripProgress,
                          minHeight: 8,
                          backgroundColor: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                          valueColor: const AlwaysStoppedAnimation(AppColors.accentTeal),
                        ),
                      ),
                    const SizedBox(height: 20),
                    if (ride != null)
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
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          '${ride.vehicleModel} • ${ride.vehicleNumber}',
                                          style: AppTextStyles.caption(secondaryColor),
                                          overflow: TextOverflow.ellipsis, // prevent overflow
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                            _circleIcon(Icons.call_rounded, AppColors.success, isDark),
                            const SizedBox(width: 8),
                            _circleIcon(Icons.message_rounded, AppColors.primaryBlue, isDark),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (ride != null)
                      GlassCard(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Destination', style: AppTextStyles.caption(secondaryColor)),
                                Text(ride.destination, style: AppTextStyles.bodyBold(textColor)),
                              ],
                            ),
                            Text('₹${ride.fare.toStringAsFixed(0)}', style: AppTextStyles.heading3(textColor)),
                          ],
                        ),
                      ),
                    const Spacer(),
                    if (stage == ActiveRideStage.completed)
                      GradientButton(
                        label: 'Done',
                        icon: Icons.check_rounded,
                        onPressed: () {
                          context.read<BookingController>().resetRide();
                          Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color.withOpacity(0.12), shape: BoxShape.circle),
      child: Icon(icon, color: color, size: 18),
    );
  }
}

/// small helper class to keep example self-contained (see note below)
class ProviderNotifierResetHelper {
  void noop() {}
}

class _PulsingRing extends StatefulWidget {
  final int delay;
  const _PulsingRing({required this.delay});

  @override
  State<_PulsingRing> createState() => _PulsingRingState();
}

class _PulsingRingState extends State<_PulsingRing> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: 1 - _controller.value,
          child: Transform.scale(
            scale: 1 + _controller.value * 1.4,
            child: Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.6), width: 2),
              ),
            ),
          ),
        );
      },
    );
  }
}