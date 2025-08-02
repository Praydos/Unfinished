import 'package:flutter/material.dart';
import 'package:pfe/home_page.dart';
import 'package:pfe/screens/cycle_page_admin.dart';
import 'package:pfe/screens/cycle_page_user.dart';
import 'package:pfe/screens/licences_page_admin.dart';
import 'package:pfe/screens/licences_page_user.dart';
import 'package:pfe/screens/masters_page_admin.dart';
import 'package:pfe/screens/masters_page_user.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key, required this.text, required this.nextPage});
  final String text;
  final String nextPage;

  // go to licenses page
  void toLicensesPage(BuildContext context) {
    // Navigate to the second page when the container is tapped
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) {
        if (nextPage == 'licence-admin') {
          return const LicencesPageAdmin();
        } else if (nextPage == 'masters-admin') {
          return const MastersPageAdmin();
        } else if (nextPage == 'cycle-admin') {
          return const CyclePageAdmin();
        } else if (nextPage == 'licence-user') {
          return const LicencesPageUser();
        } else if (nextPage == 'masters-user') {
          return const MastersPageUser();
        } else if (nextPage == 'cycle-user') {
          return const CyclePageUser();
        } else {
          return const HomePage();
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: GestureDetector(
        onTap: () {
          toLicensesPage(context);
        },
        child: Container(
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              color: Colors.indigo[600]),
          padding: const EdgeInsets.all(25),
          width: double.maxFinite,
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
