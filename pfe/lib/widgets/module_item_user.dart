import 'package:flutter/material.dart';

class ModuleItemUser extends StatefulWidget {
  const ModuleItemUser(
      {super.key,
      required this.nbrHeure,
      required this.prof,
      required this.title});

  final String prof;
  final String nbrHeure;
  final String title;

  @override
  State<ModuleItemUser> createState() {
    return _ModuleItemUserState();
  }
}

class _ModuleItemUserState extends State<ModuleItemUser> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15.0),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue.shade400,
      ),
      child: Column(
        children: [
          //title
          Text(
            widget.title.toUpperCase(),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 15),

          // prof + hours
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // prof
              Text(
                "Prof : ${widget.prof.toUpperCase()}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 20),

              // hours
              Text(
                "Nombre d'heures ${widget.nbrHeure}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
