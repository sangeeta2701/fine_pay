import 'package:fine_pay/common/common_appbar.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/card/model/card_model.dart';
import 'package:fine_pay/screens/shortcuts/card/screens/add_new_card_screen.dart';
import 'package:fine_pay/screens/shortcuts/card/widgets/card_preview.dart';
import 'package:fine_pay/screens/shortcuts/card/widgets/details_row.dart';
import 'package:flutter/material.dart';

class MyCardScreen extends StatefulWidget {
  const MyCardScreen({super.key});

  @override
  State<MyCardScreen> createState() => _MyCardScreenState();
}

class _MyCardScreenState extends State<MyCardScreen> {
  final card = CardModel(
    holder: 'Sangeeta Gupta',
    number: '1234 **** **** 9247',
    expiry: '07/30',
    type: 'Visa',
    balanace: 5120.00,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CommonAppBar(title: 'My Card'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CardPreview(card: card),
              height20,
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNewCardScreen()));
                  
                },
                child: Container(
                  height: 52,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBrown.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text('Add New Card',style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBrown
                  ),),
                ),
              ),
              height24,
              Text('Card Details',style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBrown
                  ),),
                  height16,
                  detailsRow('Balance','\$${card.balanace.toStringAsFixed(2)}'),
                  detailsRow('Card Type', card.type),
                  detailsRow('Card Holder Name', card.holder),
                  detailsRow('Expire In', card.expiry)
            ],
          ),
        ),
      ),
    );
  }

  
}

