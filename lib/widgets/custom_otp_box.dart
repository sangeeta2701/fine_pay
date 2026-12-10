import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class CustomOtpBox extends StatelessWidget {
  const CustomOtpBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppOtp.boxSize,
      width: AppOtp.boxSize,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(AppOtp.radius),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4)
          )
        ]
      ),
      child: Center(
        child: TextField(
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          decoration: InputDecoration(
            counterText: '',
            border: InputBorder.none,
          ),
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.w600
          ),
        ),
      ),
    );
  }
}