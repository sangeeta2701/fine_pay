import 'package:fine_pay/common/common_appbar.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/constsnts/sizedBox.dart';
import 'package:fine_pay/screens/shortcuts/card/widgets/custom_input_field.dart';
import 'package:fine_pay/common/custom_theme_button.dart';
import 'package:flutter/material.dart';

class AddNewCardScreen extends StatefulWidget {
  const AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() => _AddNewCardScreenState();
}

class _AddNewCardScreenState extends State<AddNewCardScreen> {
  final holderCtrl = TextEditingController();
  final numberCtrl = TextEditingController();
  final expiryCtrl = TextEditingController();
  final cvvCtrl = TextEditingController();
  String cardType = 'Visa';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CommonAppBar(title: 'Add New Card'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cardPreview(),
              height24,
              _label("Card Type"),
              height4,
              _dropdown(),
              height16,
              _label('Card Holder Nmae'),
              height4,
              CustomInputField(
                controller: holderCtrl,
                hint: 'Card Holder Name',
                onChnaged: (_) => setState(() {}),
              ),
              height16,
              _label('Card Number'),
              height4,
              CustomInputField(controller: numberCtrl, hint: 'Card Number',
              keyboard: TextInputType.number,
              onChnaged: (_)=>setState(() {
                
              })),
              height16,
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _label('Expire'),
                        height4,
                        CustomInputField(controller: expiryCtrl, hint: 'mm/yy',
                        keyboard: TextInputType.number,
                        onChnaged: (_){
                          setState(() {
                            
                          });
                        })
                      ],
                    ),
                  ),
                  width16,
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('CVV'),
                      height4,
                      CustomInputField(controller: cvvCtrl, hint: 'CVV',
                      keyboard: TextInputType.number,
                      obsure: true,
                      onChnaged: (_){
                        setState(() {
                          
                        });
                      })
                    ],
                  ))
                ],
              ),
              height40,
             CustomThemeButton(buttonText: 'Save New Crad', onPress: (){})
            ],
          ),
        ),
      ),
    );
  }

 

  Container _dropdown() {
    return Container(
      height: 52,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [AppShadow.soft],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: cardType,
          items: [
            DropdownMenuItem(value: 'Visa', child: Text('Visa')),
            DropdownMenuItem(value: 'Master Card', child: Text('Master Card')),
          ],
          onChanged: (value) {
            setState(() {
              cardType = value!;
            });
          },
        ),
      ),
    );
  }

  Text _label(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        fontFamily: 'Inter',
      ),
    );
  }

  Container _cardPreview() {
    return Container(
      height: 190,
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
                color: AppColors.backgroundColor.withValues(alpha: 0.08),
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
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.backgroundColor,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  numberCtrl.text.isEmpty
                      ? "**** **** **** ****"
                      : numberCtrl.text,
                  style: TextStyle(
                    fontSize: 22,
                    letterSpacing: 2,
                    color: AppColors.backgroundColor,
                    fontFamily: 'Inter',
                  ),
                ),
                height16,
                Row(
                  children: [
                    previewColumn(
                      "Card Holder",
                      holderCtrl.text.isEmpty ? "-------" : holderCtrl.text,
                    ),
                    previewColumn(
                      'Expire',
                      expiryCtrl.text.isEmpty ? "------" : expiryCtrl.text,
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

  Column previewColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.backgroundColor.withValues(alpha: 0.08),
            fontFamily: 'Inter',
          ),
        ),
        height4,
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.backgroundColor,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }
}
