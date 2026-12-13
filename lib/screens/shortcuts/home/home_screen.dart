import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/home/widgets/home_header_top.dart';
import 'package:fine_pay/screens/shortcuts/home/widgets/home_promo_card.dart';
import 'package:fine_pay/screens/shortcuts/home/widgets/home_quick_actions.dart';
import 'package:fine_pay/screens/shortcuts/home/widgets/home_recent_transactions.dart';
import 'package:fine_pay/screens/shortcuts/home/widgets/payment_list_grid.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBrown,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppColors.primaryBrown),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeaderTop(),
                  height24,
                  Text(
                    'Money Spend',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                  height4,
                  Text(
                    '\$22,128.22',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                  height24,
                 HomeQuickActions(),
                ],
              ),
            ),
            Positioned(
              top: 260,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.backgroundColor,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(DashboardSizes.headerRadius),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      PaymentListGrid(),
                      height24,
                      HomePromoCard(),
                      height24,
                      HomeRecentTransactions(context: context)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

 
}






