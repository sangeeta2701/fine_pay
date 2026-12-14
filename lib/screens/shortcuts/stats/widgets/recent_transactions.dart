import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:flutter/material.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({
    super.key,
    required this.title,
    required this.date,
    required this.amount,
  });

  final String title;
  final dynamic date;
  final String amount;

  @override
  Widget build(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.backgroundColor,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [AppShadow.soft]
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
          child: Icon(Icons.movie,color: AppColors.primaryBrown,),
        ),
        width12,
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w600
            ),),
            height4,
             Text(date,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              color: AppColors.textSecondary
            ),),


          ],
        )),
         Text(amount,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w600
            ),),
      ],
    ),
  );
}
}