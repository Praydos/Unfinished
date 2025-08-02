import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pfe/services/firestore_service.dart';

import 'package:flutter/material.dart';
import 'package:pfe/widgets/item_filiere_user.dart';

class MastersPageUser extends StatefulWidget {
  const MastersPageUser({super.key});
  @override
  State<MastersPageUser> createState() {
    return _MastersPageUserState();
  }
}

class _MastersPageUserState extends State<MastersPageUser> {
  final FirestoreService firestoreService = FirestoreService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Les Masters'),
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

                return FilierItemUser(
                  name: mastersName,
                  departement: depart,
                  nbrModule: nbrmod,
                  nbrSem: nbrSem,
                  docID: docID,
                );
              },
            );
          } else {
            return const Center(child: Text('no Masters Found'));
          }
        },
      ),
    );
  }
}
