import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class HomeQuickIcon extends StatelessWidget {
  const HomeQuickIcon({
    super.key,
    required this.icon,
    required this.onPress,
  });

  final IconData icon;
  final Function()? onPress;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: DashboardSizes.iconCircle,
      width: DashboardSizes.iconCircle,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.backgroundColor),
    );
  }
}