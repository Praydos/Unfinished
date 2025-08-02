import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pfe/services/firestore_service.dart';
import 'package:flutter/material.dart';
import 'package:pfe/widgets/MyTextfield2.dart';
import 'package:pfe/widgets/module_item_admin.dart';

class ModulePageAdmin extends StatefulWidget {
  const ModulePageAdmin(
      {super.key, required this.filireName, required this.idFiliere});
  //a twsel smiya d filiere ou biha andiro get query
  final String filireName;
  final String idFiliere;
  // add query sahla normal
  // attention l smiya d filiere

  //update hta hia

  @override
  State<ModulePageAdmin> createState() {
    return _ModulePageAdminState();
  }
}

class _ModulePageAdminState extends State<ModulePageAdmin> {
  final TextEditingController nbrHeure = TextEditingController();
  final TextEditingController nomModule = TextEditingController();
  final TextEditingController prof = TextEditingController();

  final FirestoreService firestoreService = FirestoreService();

  void addModuleBox({String? docID}) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' Ajouter Module',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TextField(
                //   controller: _licenceName,
                // ),
                MyTextField2(
                    controller: nomModule,
                    hintText: 'Nom du Module',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrHeure,
                    hintText: "Nomber d'heure",
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: prof,
                    hintText: 'Professeur',
                    obscureText: false),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  if (docID == null) {
                    firestoreService.addModule(
                        idfiliere: widget.idFiliere,
                        name: nomModule.text,
                        nbrHr: nbrHeure.text,
                        prof: prof.text);
                  } else {
                    firestoreService.updateModule(
                        docID: docID,
                        idFiliere: widget.idFiliere,
                        name: nomModule.text,
                        nbrHr: nbrHeure.text,
                        prof: prof.text);
                  }

                  // clear fields
                  nomModule.clear();
                  nbrHeure.clear();
                  prof.clear();

                  // close window
                  Navigator.pop(context);
                },
                child: const Text('Ajouter Module'),
              )
            ],
          );
        });
  }

  void updateModuleBox({String? docID}) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              ' mettre à jour Module',
              textAlign: TextAlign.center,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TextField(
                //   controller: _licenceName,
                // ),
                MyTextField2(
                    controller: nomModule,
                    hintText: 'Nom du Module',
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: nbrHeure,
                    hintText: "Nomber d'heure",
                    obscureText: false),
                const SizedBox(height: 5),
                MyTextField2(
                    controller: prof,
                    hintText: 'Professeur',
                    obscureText: false),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () {
                  if (docID == null) {
                    firestoreService.addModule(
                        idfiliere: widget.idFiliere,
                        name: nomModule.text,
                        nbrHr: nbrHeure.text,
                        prof: prof.text);
                  } else {
                    firestoreService.updateModule(
                        docID: docID,
                        idFiliere: widget.idFiliere,
                        name: nomModule.text,
                        nbrHr: nbrHeure.text,
                        prof: prof.text);
                  }

                  // clear fields
                  nomModule.clear();
                  nbrHeure.clear();
                  prof.clear();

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
        title: const Text('Panneau de Commande Modules'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection(
                'modules') // Replace 'your_collection' with your collection name
            .where(
              'filiere',
              isEqualTo: widget.idFiliere,
            ) // Replace 'your_field' with the field you want to query on
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const CircularProgressIndicator();
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              DocumentSnapshot document = snapshot.data!.docs[index];
              String docID = document.id;
              // Now you can access the document data using document['field_name']
              Map<String, dynamic> data =
                  document.data() as Map<String, dynamic>;
              String moduleName = data['Nom'];
              // String nbrSem = data['nbr semester'];
              String nbrHeur = data['nbr heure'];
              String prof = data['prof'];

              return ModuleItemAdmin(
                nbrHeure: nbrHeur,
                prof: prof,
                title: moduleName,
                docID: docID,
                update: updateModuleBox,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[400],
        elevation: 0,
        shape: const CircleBorder(),
        onPressed: addModuleBox,
        child: const Icon(Icons.add),
      ),
    );
  }
}
