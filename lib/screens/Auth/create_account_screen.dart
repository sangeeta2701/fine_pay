import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/screens/Auth/login_screen.dart';
import 'package:fine_pay/widgets/custom_theme_button.dart';
import 'package:fine_pay/widgets/my_input_field.dart';
import 'package:fine_pay/widgets/social_icons.dart';
import 'package:fine_pay/widgets/text_field_label.dart';
import 'package:flutter/material.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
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
            children: [
              Text(
                "Create An Account",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              Text(
                "Create an account to securely manage your money and access essential banking features",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              SizedBox(height: AppSpacing.xl),
              TextFieldLabel(text: 'Full Name'),
            
              MyinputField(hint: 'Full Name'),
              SizedBox(height: AppSpacing.md),
              TextFieldLabel(text:"Email or Phone"),
              MyinputField(hint: 'Enter email or phone'),
              SizedBox(height: AppSpacing.md),
              TextFieldLabel(text:'Password'),
              MyinputField(
                hint: 'Enter Password',
                isobsecureText: _obsecurePassword,
                suffix: IconButton(
                  onPressed: () {
                    setState(() {
                      _obsecurePassword != _obsecurePassword;
                    });
                  },
                  icon: Icon(
                    _obsecurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.md),
              Text(
                "By strting my application, I agree to Financer's Terms of service & Privacy Policy",
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  height: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.lg),
              CustomThemeButton(buttonText: 'Create An Account', onPress: (){}),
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
                      MaterialPageRoute(builder: (context) => LoginScreen()),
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
                        TextSpan(text: 'Alredy have an account? '),
                        TextSpan(
                          text: 'Login',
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




