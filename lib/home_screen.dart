import 'package:flutter/material.dart';
import 'package:tryiak/tabs/order/orders_tab.dart';
import 'package:tryiak/tabs/home/home_tab.dart';
import 'package:tryiak/nav_bar_icon.dart';
import 'package:tryiak/tabs/profile/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> tabs = [HomeTab(), ProfileTab(), OrdersTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        currentIndex: currentIndex,
        onTap: (index) {
          if (currentIndex == index) return;
          currentIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: NavBarIcon(imageName: "home"),
            label: "Home",
            activeIcon: NavBarIcon(imageName: "home_active"),
          ),
          BottomNavigationBarItem(
            icon: NavBarIcon(imageName: "profile"),
            label: "Profile",
            activeIcon: NavBarIcon(imageName: "profile_active"),
          ),
          BottomNavigationBarItem(
            icon: NavBarIcon(imageName: "history"),
            label: "Orders",
            activeIcon: NavBarIcon(imageName: "history_active"),
          ),
        ],
      ),
    );
  }
}
