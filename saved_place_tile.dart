import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../models/location_model.dart';
import '../../../routes/app_routes.dart';
import '../../../widgets/glass_card.dart';

class SavedPlaceTile extends StatelessWidget {
  final LocationModel location;
  const SavedPlaceTile({super.key, required this.location});

  IconData get _icon => location.category == 'home' ? Icons.home_rounded : Icons.work_rounded;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        onTap: () => Navigator.pushNamed(context, AppRoutes.search),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accentTeal.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_icon, color: AppColors.accentTeal, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(location.title, style: AppTextStyles.bodyBold(textColor)),
                  const SizedBox(height: 2),
                  Text(location.subtitle, style: AppTextStyles.caption(secondaryColor)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: secondaryColor),
          ],
        ),
      ),
    );
  }
}