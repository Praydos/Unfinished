import 'package:flutter/material.dart';
import 'package:pfe/auth/login.dart';
import 'package:pfe/auth/signup_page.dart';

class LoginSignupPage extends StatefulWidget {
  const LoginSignupPage({super.key});
  @override
  State<LoginSignupPage> createState() {
    return _LoginSignupPageState();
  }
}

class _LoginSignupPageState extends State<LoginSignupPage> {
  bool showLoginPage = true;

  void toggelPage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return LoginPage(
        onTap: toggelPage,
      );
    } else {
      return SignupPage(
        onTap: toggelPage,
      );
    }
  }
}
