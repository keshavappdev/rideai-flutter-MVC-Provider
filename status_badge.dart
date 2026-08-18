import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_text_styles.dart';
import '../models/ride_model.dart';

class StatusBadge extends StatelessWidget {
  final RideStatus status;
  const StatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case RideStatus.completed:
        return AppColors.success;
      case RideStatus.cancelled:
        return AppColors.danger;
      case RideStatus.ongoing:
        return AppColors.primaryBlue;
      case RideStatus.driverAssigned:
        return AppColors.accentPurple;
      case RideStatus.requested:
        return AppColors.warning;
    }
  }

  String get _label {
    switch (status) {
      case RideStatus.completed:
        return 'Completed';
      case RideStatus.cancelled:
        return 'Cancelled';
      case RideStatus.ongoing:
        return 'Ongoing';
      case RideStatus.driverAssigned:
        return 'Driver Assigned';
      case RideStatus.requested:
        return 'Requested';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(_label, style: AppTextStyles.caption(_color)),
    );
  }
}