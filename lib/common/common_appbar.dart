import 'package:fine_pay/constsnts/constants.dart';
import 'package:flutter/material.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({super.key, required this.title, this.onBack});
  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      elevation: 0,
      centerTitle: true,
      leading: Padding(padding: EdgeInsets.all(0),
      child: IconButton(onPressed: onBack?? ()=>Navigator.pop(context), icon: Icon(Icons.arrow_back_ios_new,color: Colors.black,),style: IconButton.styleFrom(
        backgroundColor: Color(0xfff5f5f5),
        shape: CircleBorder()
      ),),),
      title: Text(title,
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black
      ),),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}