import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.onTabChange});
  final void Function(int)? onTabChange;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: GNav(
        color: Colors.grey.shade400,
        activeColor: Colors.grey.shade800,
        //tabActiveBorder: Border.all(color: Colors.black),
        tabBackgroundColor: Colors.grey.shade100,
        tabBorderRadius: 30,
        mainAxisAlignment: MainAxisAlignment.center,
        onTabChange: (value) => onTabChange!(value),
        tabs: const [
          GButton(
            icon: Icons.home,
            text: 'Dashboard',
          ),
          GButton(
            icon: Icons.notifications,
            text: 'Boite de Dialogue',
          )
        ],
      ),
    );
  }
}
