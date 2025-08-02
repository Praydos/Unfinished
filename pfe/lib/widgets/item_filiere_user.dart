import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pfe/screens/module_page_user.dart';
import 'package:pfe/services/firestore_service.dart';

class FilierItemUser extends StatefulWidget {
  const FilierItemUser({
    super.key,
    required this.name,
    required this.nbrSem,
    required this.docID,
    required this.departement,
    required this.nbrModule,
  });
  final String name;
  final String nbrSem;
  final String docID;
  final String departement;
  final String nbrModule;

  //final String text;

  @override
  State<FilierItemUser> createState() => _LicenceItemState();
}

class _LicenceItemState extends State<FilierItemUser> {
  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(5),
      width: 200,
      //height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.indigo.shade400, Colors.blue]),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        color: Colors.grey.shade200,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // row

          Text(
            widget.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 3 buttons
              // detaile
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Stack(
                          children: <Widget>[
                            // Blurred background
                            Positioned.fill(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                    sigmaX: 20.0, sigmaY: 20.0),
                                child: Container(
                                  color: Colors.indigo.shade100.withOpacity(
                                      0.5), // Adjust the opacity as needed
                                ),
                              ),
                            ),
                            // Dialog content
                            AlertDialog(
                              title: Text(
                                widget.name,
                                textAlign: TextAlign.center,
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('Departement : ${widget.departement}'),
                                  const SizedBox(height: 3),
                                  Text('Nomber du semester : ${widget.nbrSem}'),
                                  const SizedBox(height: 3),
                                  Text('Nomber du module: ${widget.nbrModule}'),
                                ],
                              ),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text("Details")),

              // module
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) {
                        return ModulePageUser(
                          filireName: widget.name,
                          idFiliere: widget.docID,
                        );
                      }),
                    );
                  },
                  child: const Text("Modules")),
            ],
          ),
        ],
      ),
    );
  }
}
