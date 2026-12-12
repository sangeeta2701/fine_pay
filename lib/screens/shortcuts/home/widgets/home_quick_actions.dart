import 'package:fine_pay/screens/shortcuts/home/widgets/home_quick_icon.dart';
import 'package:flutter/material.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
     return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        HomeQuickIcon(icon: Icons.account_balance_wallet, onPress: () {}),
        HomeQuickIcon(icon: Icons.swap_horiz, onPress: () {}),
        HomeQuickIcon(icon: Icons.credit_card, onPress: () {}),
        HomeQuickIcon(icon: Icons.savings, onPress: () {}),
      ],
    );
  }
}