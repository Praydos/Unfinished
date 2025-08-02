import 'package:crnc_app/dashbord_page.dart';
import 'package:crnc_app/notification_page.dart';
import 'package:crnc_app/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const MyHomePage(),
    const NotificationPage(),
  ];

  void natigateBottomBar(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavBar(
        onTabChange: (index) => natigateBottomBar(index),
      ),
      body: pages[selectedIndex],
    );
  }
}
