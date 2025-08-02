import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pfe/services/firestore_service.dart';
import 'package:pfe/widgets/item_filiere_admin.dart';
import 'package:pfe/widgets/MyTextfield2.dart';

class CyclePageAdmin extends StatefulWidget {
  const CyclePageAdmin({super.key});
  @override
  State<CyclePageAdmin> createState() {
    return _CyclePageAdminAdminState();
  }
}

class _CyclePageAdminAdminState extends State<CyclePageAdmin> {
  final TextEditingController cycleName = TextEditingController();
  final TextEditingController nbrSemester = TextEditingController();
  final TextEditingController nbrModule = TextEditingController();
  final TextEditingController departement = TextEditingController();
  final FirestoreService firestoreService = FirestoreService();

  void addLicenceBox({
    String? docID,
  }) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' Ajouter Cycle',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyTextField2(
                    controller: cycleName,
                    hintText: 'Nom du Cycle',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrSemester,
                    hintText: 'Nomber du semester',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrModule,
                    hintText: 'Nomber du Module',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: departement,
                    hintText: 'Departement',
                    obscureText: false),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  if (docID == null) {
                    firestoreService.addCycle(
                        name: cycleName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    firestoreService.updateCycle(
                        docID: docID,
                        name: cycleName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  cycleName.clear();
                  nbrModule.clear();
                  departement.clear();

                  // close window
                  Navigator.pop(context);
                },
                child: const Text('Ajouter cycle'),
              )
            ],
          );
        });
  }

  void updateLicenceBox({
    String? docID,
  }) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' mettre à jour Cycle',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyTextField2(
                    controller: cycleName,
                    hintText: 'Nom du Cycle',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrSemester,
                    hintText: 'Nomber du semester',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrModule,
                    hintText: 'Nomber du Module',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: departement,
                    hintText: 'Departement',
                    obscureText: false),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  if (docID == null) {
                    firestoreService.addCycle(
                        name: cycleName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    firestoreService.updateCycle(
                        docID: docID,
                        name: cycleName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  cycleName.clear();
                  nbrModule.clear();
                  departement.clear();

                  // close window
                  Navigator.pop(context);
                },
                child: const Text('mettre à jour'),
              )
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Panneau de Commande Cycles'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getCycles(),
        builder: (context, snapshot) {
          //if we have data get all docs/licences
          if (snapshot.hasData) {
            List cycleList = snapshot.data!.docs;

            //display as a list
            return ListView.builder(
              itemCount: cycleList.length,
              itemBuilder: (context, index) {
                // get each individual docs
                DocumentSnapshot document = cycleList[index];
                String docID = document.id;

                //get actual data
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                String cycleName = data['name'];
                String nbrSem = data['nbr semester'];
                String nbrmod = data['nbr module'];
                String depart = data['departement'];

                //display data

                return LicenceItem(
                  departement: depart,
                  nbrModule: nbrmod,
                  name: cycleName,
                  nbrSem: nbrSem,
                  docID: docID,
                  toDelete: 'del-cycle',
                  update: updateLicenceBox,
                );
              },
            );
          } else {
            return const Center(child: Text('Aucun cycle Trouvé'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[400],
        elevation: 0,
        shape: const CircleBorder(),
        onPressed: addLicenceBox,
        child: const Icon(Icons.add),
      ),
    );
  }
}
