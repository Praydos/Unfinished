import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pfe/widgets/MyContainer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 120,
        //backgroundColor: Colors.indigo,
        title: const Text(
          'Offres Pédagogiques',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w400),
        ),
        actions: [
          IconButton(
              onPressed: signUserOut, icon: const Icon(Icons.logout_rounded))
        ],
      ),
      // body of the page
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyContainer(text: 'Licenses', nextPage: 'licence-user'),
            MyContainer(text: 'Masters', nextPage: 'masters-user'),
            MyContainer(text: "cycle d'ingenieure", nextPage: 'cycle-user'),
          ],
        ),
      ),
    );
  }
}
