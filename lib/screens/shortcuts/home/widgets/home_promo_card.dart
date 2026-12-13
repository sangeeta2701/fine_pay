import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:flutter/material.dart';

class HomePromoCard extends StatelessWidget {
  const HomePromoCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Promo & Discount',style: TextStyle(
        fontSize: 18,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),),
      height12,
      Container(
        height: 120,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primaryBrown.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Today's Promo",style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter'
                ),),
                height8,
                 Text("Get discount for every top-up,\ntransfer and payment",style: TextStyle(
                  fontSize: 13,
                  height: 1.4,
                  fontFamily: 'Inter',
                  color: AppColors.textSecondary
                ),)
              ],
            ),
            Text('40%',style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 32,
                        fontWeight: FontWeight.w700,color: AppColors.primaryBrown
                      ),),
          ],
        ),
      )
    ],
  );
}
}