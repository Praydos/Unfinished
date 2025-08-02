import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pfe/services/firestore_service.dart';
import 'package:pfe/widgets/MyTextfield2.dart';
import 'package:pfe/widgets/item_filiere_admin.dart';

class LicencesPageAdmin extends StatefulWidget {
  const LicencesPageAdmin({super.key});
  @override
  State<LicencesPageAdmin> createState() {
    return _LicencesPageAdminState();
  }
}

class _LicencesPageAdminState extends State<LicencesPageAdmin> {
  final TextEditingController _licenceName = TextEditingController();
  final TextEditingController nbrSemester = TextEditingController();
  final TextEditingController departement = TextEditingController();
  final TextEditingController nbrModule = TextEditingController();
  final FirestoreService firestoreService = FirestoreService();

  void addLicenceBox({String? docID}) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' Ajouter Licence',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TextField(
                //   controller: _licenceName,
                // ),
                MyTextField2(
                    controller: _licenceName,
                    hintText: 'Nom du Licence',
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
                  // add licence
                  if (docID == null) {
                    firestoreService.addLicence(
                        name: _licenceName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    //update licence
                    firestoreService.updateLicence(
                        docID: docID,
                        name: _licenceName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  _licenceName.clear();
                  nbrModule.clear();
                  departement.clear();

                  // close window
                  Navigator.pop(context);
                },
                child: const Text('add licence'),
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
              ' mettre à jour Licence',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TextField(
                //   controller: _licenceName,
                // ),
                MyTextField2(
                    controller: _licenceName,
                    hintText: 'Nom du Licence',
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
                  // add licence
                  if (docID == null) {
                    firestoreService.addLicence(
                        name: _licenceName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  } else {
                    //update licence
                    firestoreService.updateLicence(
                        docID: docID,
                        name: _licenceName.text,
                        nbrSem: nbrSemester.text,
                        dep: departement.text,
                        nbrMod: nbrModule.text);
                  }

                  // clear fields
                  nbrSemester.clear();
                  _licenceName.clear();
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
      //appbar
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Panneau de Commande licences'),
      ),
      //body of the page
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getLicences(),
        builder: (context, snapshot) {
          //if we have data get all docs/licences
          if (snapshot.hasData) {
            List licencesList = snapshot.data!.docs;

            //display as a list
            return ListView.builder(
              itemCount: licencesList.length,
              itemBuilder: (context, index) {
                // get each individual docs
                DocumentSnapshot document = licencesList[index];
                String docID = document.id;

                //get actual data
                Map<String, dynamic> data =
                    document.data() as Map<String, dynamic>;
                String licenceName = data['name'];
                String nbrSem = data['nbr semester'];
                String nbrmod = data['nbr module'];
                String dep = data['departement'];

                //display data

                return LicenceItem(
                  departement: dep,
                  nbrModule: nbrmod,
                  name: licenceName,
                  nbrSem: nbrSem,
                  docID: docID,
                  toDelete: 'del-licence',
                  update: updateLicenceBox,
                );
              },
            );
          } else {
            return const Center(child: Text('Aucun licence Trouvé'));
          }
        },
      ),
      //add button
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
