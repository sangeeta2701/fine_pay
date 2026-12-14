import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/screens/Auth/create_account_screen.dart';
import 'package:fine_pay/screens/Auth/otp_verification_screen.dart';
import 'package:fine_pay/widgets/custom_theme_button.dart';
import 'package:fine_pay/widgets/my_input_field.dart';
import 'package:fine_pay/widgets/social_icons.dart';
import 'package:fine_pay/widgets/text_field_label.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obsecurePassword = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Color(0xfff5f5f5f5),
                  shape: CircleBorder(),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back_ios_new),
              ),
              SizedBox(height: AppSpacing.lg),
              Text(
                'Welcome Back',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.md),
              Text(
                'Login in to securely access your account and manage your money to anytime.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.xl),
              TextFieldLabel(text: 'Email or Phone'),
              MyinputField(hint: 'Enter email address or phone number'),
              const SizedBox(height:AppSpacing.md),
              TextFieldLabel(text: 'Password'),
              MyinputField(hint: 'Enter Password',
              isobsecureText: _obsecurePassword,
              suffix: IconButton(onPressed: (){
                setState(() {
                  _obsecurePassword != _obsecurePassword;
                });
              }, icon: Icon(_obsecurePassword?Icons.visibility_outlined:Icons.visibility_off_outlined)),
              ),
              const SizedBox(height: AppSpacing.md,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Biometric Login", style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w300,
                    color: AppColors.textSecondary
                  ),),
                  GestureDetector(
                    onTap: () {
                      
                    },
                    child:  Text("Forgot Password", style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBrown
                  ),),
                  )
                ],
              ),
              const SizedBox(height: AppSpacing.lg,),
              CustomThemeButton(buttonText: 'Login', onPress: (){
               Navigator.push(context,  MaterialPageRoute(builder: (context)=>OtpVerificationScreen()));
              }),
               const SizedBox(height: AppSpacing.lg),
               Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      'or continue with',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SocialIcons(imagePath: 'assets/icons/google.png'),
                  SocialIcons(imagePath: 'assets/icons/communication.png'),
                  SocialIcons(imagePath: 'assets/icons/telegram.png'),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CreateAccountScreen()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                      children: [
                        TextSpan(text: "Don't have an account? "),
                        TextSpan(
                          text: 'Create Account',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: AppColors.primaryBrown,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
