import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/ride_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../models/ride_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/section_title.dart';
import '../../widgets/status_badge.dart';
import 'widgets/quick_action_chip.dart';
import 'widgets/saved_place_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthController>();
      if (!auth.isLoggedIn) {
        auth.loginWithDummyData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final auth = context.watch<AuthController>();
    final rideController = context.watch<RideController>();
    final user = auth.currentUser;

    final recentRides = rideController.rideHistory.take(3).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good day 👋', style: AppTextStyles.body(secondaryColor)),
                        const SizedBox(height: 2),
                        Text(
                          user?.name.split(' ').first ?? 'Rider',
                          style: AppTextStyles.heading1(textColor),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _iconButton(
                          context,
                          icon: context.watch<ThemeController>().isDarkMode
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                          onTap: () => context.read<ThemeController>().toggleTheme(),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                          child: CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.primaryBlue,
                            child: Text(
                              user?.avatarInitials ?? 'U',
                              style: AppTextStyles.bodyBold(Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: AnimatedEntranceCard(
                  index: 0,
                  child: GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryBlue.withOpacity(0.28),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search_rounded, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Where are you going?',
                              style: AppTextStyles.bodyBold(Colors.white),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.mic_rounded, color: Colors.white, size: 18),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: SizedBox(
                  height: 96,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      QuickActionChip(
                        icon: Icons.home_rounded,
                        label: 'Home',
                        index: 0,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                      ),
                      QuickActionChip(
                        icon: Icons.work_rounded,
                        label: 'Work',
                        index: 1,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                      ),
                      QuickActionChip(
                        icon: Icons.local_taxi_rounded,
                        label: 'Book Ride',
                        index: 2,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.search),
                      ),
                      QuickActionChip(
                        icon: Icons.history_rounded,
                        label: 'History',
                        index: 3,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.rideHistory),
                      ),
                      QuickActionChip(
                        icon: Icons.smart_toy_rounded,
                        label: 'AI Assistant',
                        index: 4,
                        highlight: true,
                        onTap: () => Navigator.pushNamed(context, AppRoutes.aiChat),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: SectionTitle(title: 'Saved Places'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: rideController.savedPlaces
                      .asMap()
                      .entries
                      .map((e) => AnimatedEntranceCard(
                    index: e.key,
                    child: SavedPlaceTile(location: e.value),
                  ))
                      .toList(),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: SectionTitle(
                  title: 'Recent Rides',
                  actionText: 'See all',
                  onAction: () => Navigator.pushNamed(context, AppRoutes.rideHistory),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final ride = recentRides[index];
                    return AnimatedEntranceCard(
                      index: index,
                      child: _RecentRideCard(ride: ride),
                    );
                  },
                  childCount: recentRides.length,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _AIFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _iconButton(BuildContext context, {required IconData icon, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Icon(icon, size: 20, color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
      ),
    );
  }
}

class _RecentRideCard extends StatelessWidget {
  final RideModel ride;
  const _RecentRideCard({required this.ride});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GlassCard(
        onTap: () => Navigator.pushNamed(context, AppRoutes.rideDetail, arguments: ride),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: AppColors.tealGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.directions_car_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ride.destination, style: AppTextStyles.bodyBold(textColor), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text('${ride.rideType} • ${ride.distanceKm.toStringAsFixed(1)} km', style: AppTextStyles.caption(secondaryColor)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${ride.fare.toStringAsFixed(0)}', style: AppTextStyles.bodyBold(textColor)),
                const SizedBox(height: 6),
                StatusBadge(status: ride.status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AIFab extends StatefulWidget {
  @override
  State<_AIFab> createState() => _AIFabState();
}

class _AIFabState extends State<_AIFab> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.aiChat),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final scale = 1.0 + (0.08 * (0.5 - (0.5 - _pulseController.value).abs()) * 2);
          return Transform.scale(scale: scale, child: child);
        },
        child: Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPurple.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}