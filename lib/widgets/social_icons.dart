import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class SocialIcons extends StatelessWidget {
  const SocialIcons({
    super.key,
    required this.imagePath,
  });

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      width: 52,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        shape: BoxShape.circle,
        boxShadow: [AppShadow.soft],
      ),
      child: Center(child: Image.asset(imagePath, height: 22)),
    );
  }
}