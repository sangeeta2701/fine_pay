import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:flutter/material.dart';

class HomeHeaderTop extends StatelessWidget {
  const HomeHeaderTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            height4,
            Text(
              'Hello Jordan',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 22,
                color: AppColors.backgroundColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () {},
              child: _circlieIcon(Icons.notification_add),
            ),
            width8,
            GestureDetector(
              onTap: () {},
              child: _circlieIcon(Icons.fingerprint),
            ),
          ],
        ),
      ],
    );
  }

   Container _circlieIcon(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: AppColors.backgroundColor.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.backgroundColor),
    );
  }
}