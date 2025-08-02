import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pfe/widgets/MyContainer.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  // sign out
  signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 150,
        // backgroundColor: Colors.blue[500],
        title: const Text('Panneau des programmes.'),
        actions: [
          IconButton(
              onPressed: signUserOut, icon: const Icon(Icons.logout_rounded))
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyContainer(text: 'Licenses', nextPage: 'licence-admin'),
            MyContainer(text: 'Masters', nextPage: 'masters-admin'),
            MyContainer(text: "cycle d'ingenieure", nextPage: 'cycle-admin'),
          ],
        ),
      ),
    );
  }
}
