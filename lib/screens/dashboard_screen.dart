import 'package:fine_pay/common/my_navigation_bar.dart';
import 'package:fine_pay/constsnts/constants.dart';
import 'package:fine_pay/screens/shortcuts/card/screens/my_card_screen.dart';
import 'package:fine_pay/screens/shortcuts/home/home_screen.dart';
import 'package:fine_pay/screens/shortcuts/stats/statistics_screen.dart';
import 'package:fine_pay/screens/shortcuts/profile/profile_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

List<Widget> screen = [
  HomeScreen(),
  StatisticsScreen(),
  // SizedBox(),
  MyCardScreen(),
  ProfileScreen(),
];


  void onBottomNavigationTap(int index){
    currentIndex = index;
    setState(() {
      
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: IndexedStack(
        index: currentIndex,
        children: screen,
      ),

      bottomNavigationBar: MyNavigationBar(currentIndex: currentIndex, onNvTap: onBottomNavigationTap),
      floatingActionButton: _fab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
  Widget _fab(){
    return FloatingActionButton(onPressed: (){},
    backgroundColor: AppColors.primaryBrown,
    child: Icon(Icons.fingerprint,color: AppColors.backgroundColor,),);
  }
}