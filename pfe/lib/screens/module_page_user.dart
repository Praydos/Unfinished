import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pfe/services/firestore_service.dart';
import 'package:flutter/material.dart';

import 'package:pfe/widgets/module_item_user.dart';

class ModulePageUser extends StatefulWidget {
  const ModulePageUser(
      {super.key, required this.filireName, required this.idFiliere});
  //a twsel smiya d filiere ou biha andiro get query
  final String filireName;
  final String idFiliere;
  // add query sahla normal
  // attention l smiya d filiere

  //update hta hia

  @override
  State<ModulePageUser> createState() {
    return _ModulePageUserState();
  }
}

class _ModulePageUserState extends State<ModulePageUser> {
  final TextEditingController nbrHeure = TextEditingController();
  final TextEditingController nomModule = TextEditingController();
  final TextEditingController prof = TextEditingController();

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Les Modules'),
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
              // Now you can access the document data using document['field_name']
              Map<String, dynamic> data =
                  document.data() as Map<String, dynamic>;
              String moduleName = data['Nom'];
              // String nbrSem = data['nbr semester'];
              String nbrHeur = data['nbr heure'];
              String prof = data['prof'];

              return ModuleItemUser(
                  nbrHeure: nbrHeur, prof: prof, title: moduleName);
            },
          );
        },
      ),
    );
  }
}
