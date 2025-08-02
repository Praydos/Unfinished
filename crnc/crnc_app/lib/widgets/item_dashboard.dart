import 'package:crnc_app/forms/about_page.dart';
import 'package:crnc_app/forms/ancrc.dart';
import 'package:crnc_app/forms/bank.dart';
import 'package:crnc_app/forms/contact.dart';
import 'package:crnc_app/forms/public.dart';
import 'package:crnc_app/intro_page.dart';
import 'package:crnc_app/forms/taxes.dart';
//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ItemDashboard extends StatelessWidget {
  ItemDashboard(
      {super.key,
      required this.background,
      required this.iconData,
      required this.title,
      required this.nextScreen});

  final String title;
  final IconData iconData;
  final Color background;
  String nextScreen = "";
  Widget activeScreen = const IntroPage();
  void onNextPage(Widget screen) {}

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (nextScreen == "contact-page") {
          activeScreen = const Contact();
        } else if (nextScreen == "about-page") {
          activeScreen = const About();
        } else if (nextScreen == "taxes-page") {
          activeScreen = const Taxes();
        } else if (nextScreen == "bank-page") {
          activeScreen = const Bank();
        } else if (nextScreen == "public-page") {
          activeScreen = const EtablissmentPublic();
        } else if (nextScreen == "ancrc-page") {
          activeScreen = const Ancrc();
        }
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => activeScreen));
      },
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 5),
                  color: Theme.of(context).primaryColor.withOpacity(.2),
                  spreadRadius: 2,
                  blurRadius: 5)
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: background,
                  shape: BoxShape.circle,
                ),
                child: Icon(iconData, color: Colors.white)),
            const SizedBox(height: 8),
            Text(
              title.toUpperCase(),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
