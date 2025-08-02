import 'package:crnc_app/auth/auth_page.dart';
//import 'package:crnc_app/dashbord_page.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        //width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 80),
            //const Text('CRNC LOGO'),
            const Image(
              image: AssetImage("assets/images/logo.png"),
              width: 300,
            ),
            const SizedBox(height: 40),
            const Text(
              'Application Mobile Officiel du CRNC',
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
              textAlign: TextAlign.center,
            ),
            const Text(
              'Sous Titre',
              style: TextStyle(color: Colors.black),
            ),
            const SizedBox(height: 60),
            GestureDetector(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AuthPage())), //authpage
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  color: Colors.grey.shade900,
                ),
                padding: const EdgeInsets.all(20),
                child: const Text(
                  'Continue',
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
