import 'package:flutter/material.dart';
import 'package:pfe/services/firestore_service.dart';

class ModuleItemAdmin extends StatefulWidget {
  const ModuleItemAdmin(
      {super.key,
      required this.nbrHeure,
      required this.prof,
      required this.title,
      required this.docID,
      required this.update});

  final String prof;
  final String nbrHeure;
  final String title;
  final String docID;
  final void Function({String? docID}) update;

  @override
  State<ModuleItemAdmin> createState() {
    return _ModuleItemAdminState();
  }
}

class _ModuleItemAdminState extends State<ModuleItemAdmin> {
  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15.0),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue.shade400,
      ),
      child: Column(
        children: [
          // titel + delete + update
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //title
              Text(
                widget.title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),

              Row(
                children: [
                  //update
                  IconButton(
                    onPressed: () {
                      widget.update(docID: widget.docID);
                    },
                    icon: const Icon(Icons.update_sharp),
                    color: Colors.white,
                  ),

                  //delete
                  IconButton(
                    onPressed: () {
                      firestoreService.deleteModule(widget.docID);
                    },
                    icon: const Icon(Icons.delete_sharp),
                    color: Colors.white,
                  )
                ],
              )
            ],
          ),
          const SizedBox(height: 15),

          // prof + hours
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // prof
              Text(
                "Prof : ${widget.prof}",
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
