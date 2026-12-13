import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/home/model/transaction_item.dart';
import 'package:flutter/material.dart';

class HomeRecentTransactions extends StatelessWidget {
  const HomeRecentTransactions({
    super.key,
    required this.context,
  });

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
  final items = [
    TransactionItem(title: 'Netflix Subscription', date: 'Today, 12:00 PM', amount: -80.25, icon: Icons.movie),
    TransactionItem(title: 'Apple Store', date: 'Today, 06:00 AM', amount: -125.50, icon: Icons.apple)
  ];
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Recent Transaction', style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,fontFamily: 'Inter'
          ),),
          TextButton(onPressed: (){}, child: Text('See All',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,fontFamily: 'Inter',color: AppColors.primaryBrown),))
        ],
      ),
      height16,
      Column(
        children: items.map((item){
          final isPositive = item.amount >0;
          final badgeText = item.type == 'payment'? 'Payment':'Send Money';
          final badgeColor = item.type == 'payment'?Colors.red :Colors.blue;
          return GestureDetector(
            child: Container(
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  AppShadow.soft
                ]
              ),
              child: Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBrown.withValues(alpha: 0.12),
                      shape: BoxShape.circle
                    ),
                    child: Icon(item.icon, color: AppColors.primaryBrown,),
                  ),
                  width12,
                  Expanded(child: Column(
                    children: [
                      Text(item.title,style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        fontWeight: FontWeight.w600
                      ),),
                      height4,
                      Text(item.date,style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: AppColors.textSecondary
                      ),),
                    ],
                  )),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${isPositive? '+': '-'}\\${item.amount.abs().toStringAsFixed(2)}',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        fontWeight: FontWeight.w600
                      ),),
                      height4,
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10,
                        vertical: 6),
                        decoration: BoxDecoration(
                          color: badgeColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: Text(badgeText,style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: badgeColor
                      ),),
                      )
                    ],
                  )
                ],
              ),
            ),
          );
        }).toList()
      )
    ],
  );
}
}