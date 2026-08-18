import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/animated_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    final auth = context.watch<AuthController>();
    final themeController = context.watch<ThemeController>();
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => Navigator.pop(context)),
        title: Text('Profile', style: AppTextStyles.heading3(textColor)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AnimatedEntranceCard(
              index: 0,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryBlue.withOpacity(0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      child: Text(
                        user?.avatarInitials ?? 'U',
                        style: AppTextStyles.heading1(Colors.white),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(user?.name ?? 'Guest User', style: AppTextStyles.heading2(Colors.white)),
                    const SizedBox(height: 4),
                    Text(user?.email ?? '-', style: AppTextStyles.caption(Colors.white.withOpacity(0.85))),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _statItem('${user?.totalRides ?? 0}', 'Total Rides'),
                        _verticalDivider(),
                        _statItem('${user?.rating ?? 0}', 'Rating'),
                        _verticalDivider(),
                        _statItem('${_memberYears(user?.memberSince)}', 'Years'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            AnimatedEntranceCard(
              index: 1,
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _menuTile(
                      context,
                      icon: Icons.chat_bubble_rounded,
                      color: AppColors.accentPurple,
                      title: 'AI Trip Assistant',
                      subtitle: 'Get insights on your rides',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.aiChat),
                      textColor: textColor,
                      secondaryColor: secondaryColor,
                    ),
                    _divider(isDark),
                    _menuTile(
                      context,
                      icon: Icons.history_rounded,
                      color: AppColors.primaryBlue,
                      title: 'Ride History',
                      subtitle: 'View your past trips',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.rideHistory),
                      textColor: textColor,
                      secondaryColor: secondaryColor,
                    ),
                    _divider(isDark),
                    _menuTile(
                      context,
                      icon: Icons.account_balance_wallet_rounded,
                      color: AppColors.success,
                      title: 'Wallet & Payments',
                      subtitle: '₹2,450.00 available',
                      onTap: () {},
                      textColor: textColor,
                      secondaryColor: secondaryColor,
                    ),
                    _divider(isDark),
                    _menuTile(
                      context,
                      icon: Icons.location_on_rounded,
                      color: AppColors.accentTeal,
                      title: 'Saved Places',
                      subtitle: 'Home, Work & more',
                      onTap: () {},
                      textColor: textColor,
                      secondaryColor: secondaryColor,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedEntranceCard(
              index: 2,
              child: GlassCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              themeController.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                              color: AppColors.primaryBlue,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text('Dark Mode', style: AppTextStyles.bodyBold(textColor)),
                          ),
                          Switch(
                            value: themeController.isDarkMode,
                            activeColor: AppColors.primaryBlue,
                            onChanged: (_) => themeController.toggleTheme(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedEntranceCard(
              index: 3,
              child: GestureDetector(
                onTap: () {
                  auth.logout();
                  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.onboarding, (route) => false);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.danger.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.logout_rounded, color: AppColors.danger, size: 20),
                      const SizedBox(width: 8),
                      Text('Log Out', style: AppTextStyles.bodyBold(AppColors.danger)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _memberYears(DateTime? date) {
    if (date == null) return 0;
    final diff = DateTime.now().difference(date).inDays / 365;
    return diff < 1 ? 1 : diff.floor();
  }

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.heading3(Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption(Colors.white.withOpacity(0.85))),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(height: 30, width: 1, color: Colors.white.withOpacity(0.3));
  }

  Widget _divider(bool isDark) {
    return Divider(height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder);
  }

  Widget _menuTile(
      BuildContext context, {
        required IconData icon,
        required Color color,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
        required Color textColor,
        required Color secondaryColor,
      }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.bodyBold(textColor)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: AppTextStyles.caption(secondaryColor)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: secondaryColor),
            ],
          ),
        ),
      ),
    );
  }
}