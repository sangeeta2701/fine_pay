import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/stats/model/monthly_spending.dart';
import 'package:flutter/material.dart';

class BarChart extends StatelessWidget {
   BarChart({super.key, required this.data});
  List<MonthlySpending> data;

  @override
  Widget build(BuildContext context) {
    const maxValue = 40000;
    return SizedBox(
      height: 220,
      child: Column(
        children: [
          Row(
            children: [
              width30,
              Expanded(child: Divider()),
            ],
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                width30,
                ...data.map((item) {
                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            bar(
                              height: 160 * (item.previous / maxValue),
                              color: Colors.grey.shade200,
                            ),
                            bar(
                              height: 160 * (item.value / maxValue),
                              color: AppColors.primaryBrown,
                            ),
                          ],
                        ),
                        height8,
                        Text(
                          item.month,
                          style: TextStyle(fontFamily: 'Inter', fontSize: 13),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget bar({required double height, required Color color}) {
    return Container(
      width: 22,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}