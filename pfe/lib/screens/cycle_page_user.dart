import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pfe/services/firestore_service.dart';

import 'package:flutter/material.dart';
import 'package:pfe/widgets/item_filiere_user.dart';

class CyclePageUser extends StatefulWidget {
  const CyclePageUser({super.key});
  @override
  State<CyclePageUser> createState() {
    return _CyclePageAdminUserState();
  }
}

class _CyclePageAdminUserState extends State<CyclePageUser> {
  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        title: const Text('Les Masters'),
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

                return FilierItemUser(
                  departement: depart,
                  nbrModule: nbrmod,
                  name: cycleName,
                  nbrSem: nbrSem,
                  docID: docID,
                );
              },
            );
          } else {
            return const Center(child: Text('no Master Found'));
          }
        },
      ),
    );
  }
}
