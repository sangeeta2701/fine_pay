import 'package:fine_pay/common/nav_items.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class MyNavigationBar extends StatelessWidget {
  const MyNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onNvTap,
  });
  final int currentIndex;
  final void Function(int) onNvTap;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 8,
      color: AppColors.backgroundColor,
      elevation: 4,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            NavItems(
              icon: Icons.home,
              label: 'Home',
              active: currentIndex == 0,
              onTap: () => onNvTap(0),
            ),

            NavItems(
              icon: Icons.bar_chart,
              label: 'Statics',
              active: currentIndex == 1,
              onTap: () => onNvTap(1),
            ),
            NavItems(
              icon: Icons.credit_card,
              label: 'My Card',
              active: currentIndex == 2,
              onTap: () => onNvTap(2),
            ),
            NavItems(
              icon: Icons.person,
              label: 'Profile',
              active: currentIndex == 3,
              onTap: () => onNvTap(3),
            ),
          ],
        ),
      ),
    );
  }
}
