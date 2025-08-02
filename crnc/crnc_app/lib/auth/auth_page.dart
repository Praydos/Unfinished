import 'package:crnc_app/auth/login_page.dart';
//import 'package:crnc/auth/lognin_signup.dart';
import 'package:crnc_app/dashbord_page.dart';
import 'package:crnc_app/home_page.dart';
//import 'package:crnc/auth/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // user loged in
          if (snapshot.hasData) {
            return const HomePage();
          } else {
            return const LoginPage();
          }

          //user not loged in
        },
      ),
    );
  }
}
