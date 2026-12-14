import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/dashboard_screen.dart';
import 'package:fine_pay/widgets/custom_otp_box.dart';
import 'package:fine_pay/widgets/custom_theme_button.dart';
import 'package:flutter/material.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  @override
  Widget build(BuildContext context) {
    return 
     Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(child: Center(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.backgroundColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Color(0x22000000),
                blurRadius: 20,
                offset: Offset(0, 10)
              )
            ]
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: AppColors.primaryBrown.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.verified,size: 36,
                color: AppColors.primaryBrown,),
              ),
              height20,
              Text('Enter Verification Code!',style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 20,fontWeight: FontWeight.w700,
                color: AppColors.textPrimary
              ),),
              height8,
              Text('Enter the 4-digit verification code sent to your email address.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                height: 1.5,
                color: AppColors.textSecondary
              ),),
              height24,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (_)=>CustomOtpBox()),
              ),
              height20,
              RichText(text: const TextSpan(
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                children: [
                  TextSpan(text: "Did't get the code? "),
                  TextSpan(text: "Resend It",style: TextStyle(
                    color: AppColors.primaryBrown,
                    fontWeight: FontWeight.w600
                  ))
                ]
              ),),
              height24,
             CustomThemeButton(buttonText: "Verify", onPress: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>DashboardScreen(),),);
             })
            ],
          ),
        ),),
      )),
     );
  }
}

