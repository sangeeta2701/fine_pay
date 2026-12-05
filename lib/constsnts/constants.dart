import 'package:flutter/material.dart';

class AppSpacing{
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

}


class AppRadius{
  static const double sm = 8;
  static const double md  = 12;
  static const double lg = 20;
  static const double button = 24;
}


class AppColors{
  static const backgroundColor = Colors.white;
  static const primaryBrown =  Colors.brown;

  static const textPrimary =  Color(0xff111111);
  static const textSecondary = Colors.grey;
  static const indicatorActive =  Color(0xff3d7e2c);
  static const indicatorInactive = Color(0xffe0e0e0);

  static const devider = Color(0xffededed);
  static const bgOverlay =  Color(0xb3000000);

  static const cardColor =  Colors.white;
  static const iconBg = Color(0xffe7f4e5);
  static const border = Color(0xffe5e7eb);

}


class AppInput{
  static const height =  56.0;
  static const radius = 14.0;
}

class AppShadow{
  static const soft = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 12,
    offset: Offset(0, 4)
  );
}

class AppOtp{
  static const boxSize = 56.0;
  static const radius = 14.0;
}

class DashboardSizes {
  static const headerRadius = 32.0;
  static const iconCircle = 56.0;
}