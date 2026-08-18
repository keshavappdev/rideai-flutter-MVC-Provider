import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../widgets/animated_card.dart';

class QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int index;
  final bool highlight;

  const QuickActionChip({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.index = 0,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedEntranceCard(
      index: index,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 78,
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: highlight ? AppColors.primaryGradient : null,
            color: highlight ? null : (isDark ? AppColors.darkCard : Colors.white),
            borderRadius: BorderRadius.circular(18),
            border: highlight ? null : Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
            boxShadow: [
              BoxShadow(
                color: highlight ? AppColors.accentPurple.withOpacity(0.25) : Colors.black.withOpacity(0.03),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: highlight ? Colors.white : AppColors.primaryBlue, size: 24),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppTextStyles.caption(
                  highlight ? Colors.white : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}