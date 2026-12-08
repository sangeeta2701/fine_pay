import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class MyinputField extends StatelessWidget {
  const MyinputField({
    super.key,
    required this.hint,
     this.isobsecureText = false,
    this.suffix
  });

  final String hint;
  final bool isobsecureText;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppInput.height,
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(AppInput.radius),
        boxShadow: [AppShadow.soft]
      ),
      child: Center(
        child: TextField(
          obscureText: isobsecureText,
          decoration: InputDecoration(
            hintText: hint,
            border: InputBorder.none,
            hintStyle: TextStyle(
              fontFamily: 'Inter',
              color: AppColors.textSecondary
            ),
            suffixIcon: suffix
          ),
        ),
      ),
    
    );
  }
}