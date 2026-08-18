import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/ride_controller.dart';
import '../../models/ride_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/status_badge.dart';

class RideHistoryScreen extends StatefulWidget {
  const RideHistoryScreen({super.key});

  @override
  State<RideHistoryScreen> createState() => _RideHistoryScreenState();
}

class _RideHistoryScreenState extends State<RideHistoryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<RideModel> _filterRides(List<RideModel> rides, int tabIndex) {
    switch (tabIndex) {
      case 1:
        return rides.where((r) => r.status == RideStatus.completed).toList();
      case 2:
        return rides.where((r) => r.status == RideStatus.cancelled).toList();
      default:
        return rides;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final rides = context.watch<RideController>().rideHistory;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: Text('Ride History', style: AppTextStyles.heading3(textColor)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primaryBlue,
          unselectedLabelColor: secondaryColor,
          indicatorColor: AppColors.primaryBlue,
          indicatorSize: TabBarIndicatorSize.label,
          labelStyle: AppTextStyles.bodyBold(AppColors.primaryBlue),
          unselectedLabelStyle: AppTextStyles.body(secondaryColor),
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: List.generate(3, (tabIndex) {
          final filtered = _filterRides(rides, tabIndex);
          if (filtered.isEmpty) {
            return Center(
              child: Text('No rides found', style: AppTextStyles.body(secondaryColor)),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final ride = filtered[index];
              return AnimatedEntranceCard(
                index: index,
                child: _HistoryCard(ride: ride),
              );
            },
          );
        }),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final RideModel ride;
  const _HistoryCard({required this.ride});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GlassCard(
        onTap: () => Navigator.pushNamed(context, AppRoutes.rideDetail, arguments: ride),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${ride.dateTime.day}/${ride.dateTime.month}/${ride.dateTime.year}',
                  style: AppTextStyles.caption(secondaryColor),
                ),
                StatusBadge(status: ride.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: AppColors.tealGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.directions_car_rounded, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ride.destination, style: AppTextStyles.bodyBold(textColor), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text('${ride.rideType} • ${ride.distanceKm.toStringAsFixed(1)} km', style: AppTextStyles.caption(secondaryColor)),
                    ],
                  ),
                ),
                Text('₹${ride.fare.toStringAsFixed(0)}', style: AppTextStyles.bodyBold(textColor)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}