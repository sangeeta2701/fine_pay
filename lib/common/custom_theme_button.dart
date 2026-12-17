import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class CustomThemeButton extends StatelessWidget {
  const CustomThemeButton({
    super.key,
    required this.buttonText,
    required this.onPress,
  });
  final String buttonText;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBrown,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        ),
        onPressed: onPress,
        child: Text(
          buttonText,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.backgroundColor,
          ),
        ),
      ),
    );
  }
}