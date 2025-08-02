import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pfe/services/firestore_service.dart';

import 'package:flutter/material.dart';
import 'package:pfe/widgets/item_filiere_user.dart';

class LicencesPageUser extends StatefulWidget {
  const LicencesPageUser({super.key});
  @override
  State<LicencesPageUser> createState() {
    return _LicencesPageUserState();
  }
}

class _LicencesPageUserState extends State<LicencesPageUser> {
  final FirestoreService firestoreService = FirestoreService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Les licences'),
      ),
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

                return FilierItemUser(
                  departement: dep,
                  nbrModule: nbrmod,
                  name: licenceName,
                  nbrSem: nbrSem,
                  docID: docID,
                );
              },
            );
          } else {
            return const Center(child: Text('no Licences Found'));
          }
        },
      ),
    );
  }
}
