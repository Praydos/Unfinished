import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pfe/screens/module_page_admin.dart';
import 'package:pfe/services/firestore_service.dart';

class LicenceItem extends StatefulWidget {
  const LicenceItem({
    super.key,
    required this.name,
    required this.nbrSem,
    required this.docID,
    required this.toDelete,
    required this.departement,
    required this.nbrModule,
    required this.update,
  });
  final String name;
  final String nbrSem;
  final String docID;
  final String toDelete;
  final String departement;
  final String nbrModule;
  final void Function({String? docID}) update;

  //men hna l les module

  //final String text;

  @override
  State<LicenceItem> createState() => _LicenceItemState();
}

class _LicenceItemState extends State<LicenceItem> {
  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      width: 200,
      //height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.indigo.shade400, Colors.blue]),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        color: Colors.grey.shade200,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // row 2 items
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // text
              Text(
                widget.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ), //changabale

              //icon
              //delete the item itself
              //this the i want you to make an action that delete the item itself
              IconButton(
                  onPressed: () {
                    if ('del-licence' == widget.toDelete) {
                      firestoreService.deleteLicence(widget.docID);
                    } else if ('del-master' == widget.toDelete) {
                      firestoreService.deleteMaster(widget.docID);
                    } else if ('del-cycle' == widget.toDelete) {
                      firestoreService.deleteCycle(widget.docID);
                    }
                  },
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ))
            ],
          ),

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

              // update
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    widget.update(docID: widget.docID);
                  },
                  child: const Text("Update")),

              // modules
              // page module atakhone nom d filiere men hna
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) {
                        return ModulePageAdmin(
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
