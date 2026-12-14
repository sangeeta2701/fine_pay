import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/card/model/card_model.dart';
import 'package:flutter/material.dart';

class CardPreview extends StatelessWidget {
  const CardPreview({
    super.key,
    required this.card,
  });

  final CardModel card;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primaryBrown,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -40,
            bottom: -40,
            child: Container(
              height: 140,
              width: 140,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor.withValues(
                  alpha: 0.08,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    'VISA',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.backgroundColor,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  card.number,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 22,
                    letterSpacing: 2,
                    color: AppColors.backgroundColor,
                  ),
                ),
                height16,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Card Holder',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
    
                            color: AppColors.backgroundColor
                                .withValues(alpha: 0.8),
                          ),
                        ),
                        height4,
                        Text(
                          card.holder,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.backgroundColor,
                          ),
                        ),
                      ],
                    ),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Expire',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
    
                            color: AppColors.backgroundColor
                                .withValues(alpha: 0.8),
                          ),
                        ),
                        height4,
                        Text(
                          card.expiry,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.backgroundColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
