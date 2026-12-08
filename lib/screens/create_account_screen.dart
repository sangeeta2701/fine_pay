import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/widgets/my_input_field.dart';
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
              _label('Full Name'),
              MyinputField(hint: 'Full Name'),
              SizedBox(height: AppSpacing.md),
              _label("Email or Phone"),
              MyinputField(hint: 'Enter email or phone'),
              SizedBox(height: AppSpacing.md),
              _label('Password'),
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
              SizedBox(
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
                  onPressed: () {},
                  child: Text(
                    'Create An Account',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                ),
              ),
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
                  _socialIcon('assets/icons/google.png'),
                  _socialIcon('assets/icons/communication.png'),
                  _socialIcon('assets/icons/telegram.png')
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: GestureDetector(
                  onTap: () {
                    
                  },
                  child: RichText(text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: AppColors.textSecondary
                    ),
                    children: [
                      TextSpan(text: 'Alredy have an account? '),
                      TextSpan(text: 'Login', style: TextStyle(
                        fontFamily: 'Inter',
                        color: AppColors.primaryBrown,
                        fontWeight: FontWeight.w600
                      ))
                    ]
                  )),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Container _socialIcon(String imagePath) {
    return Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundColor,
                    shape: BoxShape.circle,
                    boxShadow: [AppShadow.soft]
                  ),
                  child: Center(child: Image.asset(imagePath, height: 22,),),
                );
  }

  Padding _label(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
