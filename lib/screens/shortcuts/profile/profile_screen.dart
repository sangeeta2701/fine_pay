import 'package:fine_pay/common/common_appbar.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CommonAppBar(title: 'Profile'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 70,
                        width: 70,
                        child: CircularProgressIndicator(
                          value: 0.85,
                          strokeWidth: 4,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: AlwaysStoppedAnimation(
                            AppColors.primaryBrown,
                          ),
                        ),
                      ),
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(
                          'https://imgs.search.brave.com/1_Qe7Nmsy9RgVRPMG55CGG0ViCclbCj-eRCMZBvJeko/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9waWNz/YXJ0LmNvbS9sYW5k/aW5ncy1zc3IvX25l/eHQvaW1hZ2UvP3Vy/bD1odHRwczovL3Bj/ZG4ucGljc2FydC5j/b20vY21zLXVwbG9h/ZHMvYWQ5Zjg5MzYt/MzliOC00ZTE4LTg2/MGItYTlmZTNhNjc2/ODNjLmF2aWYmdz0z/ODQwJnE9NzU',
                        ),
                      ),
                    ],
                  ),
                  width16,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sangeeta Gupta',
                        style: TextStyle(
                          fontSize: 18,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      height4,
                      Text(
                        'sangeeta@gmail.com',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Inter',
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBrown.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.edit, color: AppColors.primaryBrown),
                  ),
                ],
              ),
              height40,
              _sectionTitle('Account Info'),
              _infoItems(Icons.location_on, 'My Address'),
              _infoItems(Icons.credit_card, 'My Card'),
              _infoItems(Icons.history, 'Transaction History'),
              _infoItems(Icons.security, 'Security'),
              height24,
              _sectionTitle('Help & Support'),
               _infoItems(Icons.help_outlined, 'Help Centa'),
              _infoItems(Icons.person_add, 'Invite Friends'),
              _infoItems(Icons.privacy_tip, 'Privacy Policy'),
              height24,
              Container(
                height: 54,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16)
                ),
                alignment: Alignment.center,
                child:Text(
              'Logout',
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                color: Colors.red
              ),
            ), 
              ),
              height24
            ],
          ),
        ),
      ),
    );
  }

  Container _infoItems(IconData icon, String text) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [AppShadow.soft],
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryBrown.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryBrown),
          ),
          width12,
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(Icons.chevron_right),
        ],
      ),
    );
  }

  Padding _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
