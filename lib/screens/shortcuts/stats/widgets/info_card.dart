import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:flutter/material.dart';

class InfoCrad extends StatelessWidget {
  const InfoCrad({super.key,required this.icon, required this.label, required this.amount});
  final IconData icon;
  final String label,amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [AppShadow.soft]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryBrown.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon,color: AppColors.primaryBrown,),
          ),
          height12,
          Text(label,style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            color: AppColors.textSecondary
          ),),
          height4,
           Text(label,style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 18,
            fontWeight: FontWeight.w700
          ),)
        ],
      ),
    );
  }
}