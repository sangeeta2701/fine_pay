import 'package:fine_pay/common/common_appbar.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/stats/model/monthly_spending.dart';
import 'package:fine_pay/screens/shortcuts/stats/widgets/bar_chart.dart';
import 'package:fine_pay/screens/shortcuts/stats/widgets/info_card.dart';
import 'package:fine_pay/screens/shortcuts/stats/widgets/recent_transactions.dart';
import 'package:flutter/material.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final data = [
    MonthlySpending(month: 'Sep', value: 32000, previous: 22000),
    MonthlySpending(month: 'Oct', value: 35000, previous: 26000),
    MonthlySpending(month: 'Nov', value: 26000, previous: 38000),
    MonthlySpending(month: 'Dec', value: 30000, previous: 18000),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CommonAppBar(title: 'Statics'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total Spending',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              height8,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$35000',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Monthly',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 14),
                      ),
                      width4,
                      Icon(Icons.expand_more),
                    ],
                  ),
                ],
              ),
              BarChart(data: data),
              height24,
              Row(
                children: [
                  Expanded(
                    child: InfoCrad(
                      icon: Icons.account_balance_wallet,
                      label: 'Income',
                      amount: '\$20,000',
                    ),
                  ),
                  width16,
                  Expanded(
                    child: InfoCrad(
                      icon: Icons.credit_card,
                      label: 'Expenses',
                      amount: '\$15,000',
                    ),
                  ),
                ],
              ),
              height24,
              Text(
                'Recent Transactions',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              height16,
              RecentTransactions(title: 'Netflix Subscription', date: 'Today, 12:00 PM', amount: '-\$80.25')
            ],
          ),
        ),
      ),
    );
  }

  
}


