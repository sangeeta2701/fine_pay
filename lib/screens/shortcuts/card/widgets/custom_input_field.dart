  import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';


  // ignore: must_be_immutable
  class CustomInputField extends StatelessWidget {
   CustomInputField({super.key,required this.controller,
    required  this.hint,
     this.keyboard = TextInputType.text,
     this.obsure = false,
    this.onChnaged, });

    final TextEditingController controller;
    final String hint;
    final TextInputType? keyboard;
    final bool? obsure;
    Function(String)? onChnaged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [AppShadow.soft],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        obscureText: obsure!,
        onChanged: onChnaged,
        decoration: InputDecoration(hintText: hint, border: InputBorder.none),
      ),
    );
  }
}