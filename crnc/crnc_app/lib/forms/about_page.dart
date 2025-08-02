import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        title: const Text('A Propos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Image(image: AssetImage("assets/images/copyright.png")),
              Text(
                "Application Mobile Officiel du CRNC",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 34),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Text(
                "Voici l'application mobile officielle de CRNC, une solution numérique pour la gestion des réclamations. Cette Application est develloper par DICTON,",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 50),
              Text("Tous droits réservés à dicton 2024")
            ],
          ),
        ),
      ),
    );
  }
}
