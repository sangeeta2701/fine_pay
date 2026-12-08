import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class IndicatorDot extends StatelessWidget {
  const IndicatorDot({super.key, required this.isActive});
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 4),
      height: 7,
      width: isActive?27:7,
      decoration: BoxDecoration(
        color: isActive? AppColors.indicatorActive: AppColors.indicatorInactive,
        borderRadius: BorderRadius.circular(8)
      ),
    );
  }
}