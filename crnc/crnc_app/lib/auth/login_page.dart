import 'package:crnc_app/widgets/my_button.dart';
import 'package:crnc_app/widgets/my_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  //void Function() onTap;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  void signUserIn() async {
    // show loading
    showDialog(
      context: context,
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
    try {
//try sign in
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      if (mounted) {
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      emailController.clear();
      passwordController.clear();
      if (mounted) {
        Navigator.pop(context);
      }
      wrongEmailDialog();
      // if (e.code == 'user-not-found') {
      //   wrongEmailDialog();
      // } else if (e.code == "wrong-password") {
      //   wrongPasswordDialog();
      // }
    }

    // pop loading
    setDisplayName(usernameController.text);
  }

  void wrongEmailDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return const AlertDialog(
          title: Text(
            "Wrong Email or password",
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }

  void setDisplayName(String newName) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    User? user = auth.currentUser;

    if (user != null) {
      try {
        await user.updateProfile(displayName: newName);
        await user.reload();
        User updatedUser = auth.currentUser!;
        print('User Display Name Updated: ${updatedUser.displayName}');
      } catch (e) {
        print('Error updating display name: $e');
      }
    } else {
      print('No user signed in.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //const SizedBox(height: 0),
                // logo
                const Icon(
                  Icons.lock,
                  size: 100,
                ),
                const SizedBox(height: 20),

                // welcom
                const Text(
                  "Bienvenue, connectez-vous avec votre compte",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 40),

                //username textfield
                MyTextField(
                  controller: usernameController,
                  hintText: "Username",
                  obscureText: false,
                ),
                const SizedBox(height: 10),
                MyTextField(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                ),
                const SizedBox(height: 10),
                MyTextField(
                  controller: passwordController,
                  hintText: "Mot de Passe",
                  obscureText: true,
                ),
                const SizedBox(height: 5),

                //forgot password
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 35),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.end,
                //     children: [
                //       Text(
                //         "Forgot Password?",
                //         style: TextStyle(color: Colors.grey.shade700),
                //       ),
                //     ],
                //   ),
                // ),

                const SizedBox(height: 35),

                //sign in button
                MyButton(
                  onTap: signUserIn,
                  text: "Connectez-Vous",
                ),
                const SizedBox(height: 30),
                //sign up
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     const Text("You Don't Have Account?"),
                //     const SizedBox(width: 10),
                //     GestureDetector(
                //       onTap: widget.onTap,
                //       child: const Text(
                //         "Register Now",
                //         style: TextStyle(color: Colors.blue),
                //       ),
                //     ),
                //   ],
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
