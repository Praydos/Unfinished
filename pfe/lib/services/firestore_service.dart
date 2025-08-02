import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  //licences ********************************************

  //get collection of licences
  final CollectionReference licences =
      FirebaseFirestore.instance.collection('licences');

  //add

  Future<void> addLicence(
      {String? name, String? nbrSem, String? nbrMod, String? dep}) {
    return licences.add({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //read
  Stream<QuerySnapshot> getLicences() {
    final licencesStrem =
        licences.orderBy('timestamp', descending: true).snapshots();
    return licencesStrem;
  }

  //update
  Future<void> updateLicence(
      {required docID,
      String? name,
      String? nbrSem,
      String? nbrMod,
      String? dep}) {
    return licences.doc(docID).update({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //deleter

  Future<void> deleteLicence(String docID) {
    return licences.doc(docID).delete();
  }

  //masters *********************************************

  //get collection of maters
  final CollectionReference masters =
      FirebaseFirestore.instance.collection('masters');

  //add
  Future<void> addMasters(
      {String? name, String? nbrSem, String? nbrMod, String? dep}) {
    return masters.add({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //read
  Stream<QuerySnapshot> getMasters() {
    final mastersStrem =
        masters.orderBy('timestamp', descending: true).snapshots();
    return mastersStrem;
  }

  //update
  Future<void> updateMaster(
      {required docID,
      String? name,
      String? nbrSem,
      String? nbrMod,
      String? dep}) {
    return masters.doc(docID).update({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //deleter
  Future<void> deleteMaster(String docID) {
    return masters.doc(docID).delete();
  }

  //cycles  *********************************************

  //get collection of cycles

  final CollectionReference cycle =
      FirebaseFirestore.instance.collection('cycles');

  //add
  Future<void> addCycle(
      {String? name, String? nbrSem, String? nbrMod, String? dep}) {
    return cycle.add({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //read
  Stream<QuerySnapshot> getCycles() {
    final cyclesStrem =
        cycle.orderBy('timestamp', descending: true).snapshots();
    return cyclesStrem;
  }

  //update
  Future<void> updateCycle(
      {required docID,
      String? name,
      String? nbrSem,
      String? nbrMod,
      String? dep}) {
    return cycle.doc(docID).update({
      'name': name,
      'nbr semester': nbrSem,
      'nbr module': nbrMod,
      'departement': dep,
      'timestamp': Timestamp.now(),
    });
  }

  //deleter
  Future<void> deleteCycle(String docID) {
    return cycle.doc(docID).delete();
  }

  //semester************************************************************
//get collection of Modules

  //get collection of licences
  final CollectionReference modules =
      FirebaseFirestore.instance.collection('modules');

  //add

  Future<void> addModule(
      {String? name, String? nbrHr, String? prof, String? idfiliere}) {
    return modules.add({
      'Nom': name,
      'nbr heure': nbrHr,
      'prof': prof,
      'filiere': idfiliere,
      'timestamp': Timestamp.now(),
    });
  }

  //read
  Stream<QuerySnapshot> getModules() {
    final modulesStrem =
        modules.orderBy('timestamp', descending: true).snapshots();
    return modulesStrem;
  }

  //update
  Future<void> updateModule(
      {required docID,
      String? name,
      String? nbrHr,
      String? prof,
      String? idFiliere}) {
    return modules.doc(docID).update({
      'Nom': name,
      'nbr heure': nbrHr,
      'prof': prof,
      'idFiliere': idFiliere,
      'timestamp': Timestamp.now(),
    });
  }

  //deleter

  Future<void> deleteModule(String docID) {
    return modules.doc(docID).delete();
  }
}
