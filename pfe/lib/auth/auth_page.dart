import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pfe/auth/login_signup_page.dart';
import 'package:pfe/dashboard_page.dart';
import 'package:pfe/home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          //user is logged in
          if (snapshot.hasData) {
            if (snapshot.data!.email == 'admin@mail.com') {
              return const DashboardPage();
            } else {
              return const HomePage();
            }
          }

          //user is not logged in
          else {
            return const LoginSignupPage();
          }
        },
      ),
    );
  }
}
