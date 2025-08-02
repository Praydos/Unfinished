import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pfe/services/firestore_service.dart';
import 'package:pfe/widgets/MyTextfield2.dart';
import 'package:pfe/widgets/item_filiere_admin.dart';

class MastersPageAdmin extends StatefulWidget {
  const MastersPageAdmin({super.key});
  @override
  State<MastersPageAdmin> createState() {
    return _MastersPageAdminState();
  }
}

class _MastersPageAdminState extends State<MastersPageAdmin> {
  final TextEditingController masterName = TextEditingController();
  final TextEditingController nbrSemester = TextEditingController();
  final TextEditingController nbrModule = TextEditingController();
  final TextEditingController departement = TextEditingController();
  final FirestoreService firestoreService = FirestoreService();

  void addLicenceBox({String? docID}) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' Ajouter Master',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyTextField2(
                    controller: masterName,
                    hintText: 'Nom du master',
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
                    firestoreService.addMasters(
                        name: masterName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    firestoreService.updateMaster(
                        docID: docID,
                        name: masterName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  masterName.clear();
                  departement.clear();
                  nbrModule.clear();

                  // close window
                  Navigator.pop(context);
                },
                child: const Text('add Master'),
              )
            ],
          );
        });
  }

  void updateLicenceBox({String? docID}) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' mettre à jour Master',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MyTextField2(
                    controller: masterName,
                    hintText: 'Nom du master',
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
                    firestoreService.addMasters(
                        name: masterName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    firestoreService.updateMaster(
                        docID: docID,
                        name: masterName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  masterName.clear();
                  departement.clear();
                  nbrModule.clear();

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
        title: const Text('Panneau de Commande Masters'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getMasters(),
        builder: (context, snapshot) {
          //if we have data get all docs/licences
          if (snapshot.hasData) {
            List mastersList = snapshot.data!.docs;

            //display as a list
            return ListView.builder(
              itemCount: mastersList.length,
              itemBuilder: (context, index) {
                // get each individual docs
                DocumentSnapshot document = mastersList[index];
                String docID = document.id;

                //get actual data
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                String mastersName = data['name'];
                String nbrSem = data['nbr semester'];
                String nbrmod = data['nbr module'];
                String depart = data['departement'];

                //display data

                return LicenceItem(
                  name: mastersName,
                  departement: depart,
                  nbrModule: nbrmod,
                  nbrSem: nbrSem,
                  docID: docID,
                  toDelete: 'del-master',
                  update: updateLicenceBox,
                );
              },
            );
          } else {
            return const Center(child: Text('Aucun master Trouvé'));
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
