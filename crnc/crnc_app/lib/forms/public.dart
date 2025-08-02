import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

class EtablissmentPublic extends StatefulWidget {
  const EtablissmentPublic({super.key});
  @override
  State<EtablissmentPublic> createState() {
    return _EtablissmentPublicState();
  }
}

class _EtablissmentPublicState extends State<EtablissmentPublic> {
  //String? selectedValue;
  bool _isFilePickerActive = false;
  final _objController = TextEditingController();
  final _sujetController = TextEditingController();
  final _champController = TextEditingController();
  PlatformFile? pickedFile;
  File? file;
  final _formKey = GlobalKey<FormState>();

  Future<void> insertData() async {
    String uri = "http://192.168.100.145/crnc/connection.php";
    var res = await http.post(Uri.parse(uri), body: {
      'region': _champController.text,
      'objet': _objController.text,
      'sujet': _sujetController.text,
      'nom': getDisplayName(),
    });

    if (res.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 1),
          content: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.greenAccent.shade700,
              borderRadius: BorderRadius.circular(20),
            ),
            height: 60,
            child: const Center(
              child: Text(
                'Data sent successfully',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
          //behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      );
    } else {
      print('Failed to send data. Error: ${res.reasonPhrase}');
    }
  }

  String getDisplayName() {
    FirebaseAuth auth = FirebaseAuth.instance;
    User? user = auth.currentUser;

    if (user != null) {
      String displayName = user.displayName ?? 'No Display Name';
      print('User Display Name: $displayName');
      return displayName;
    } else {
      print('No user signed in.');
      return 'No user signed in.';
    }
  }

  Future<void> pickFile() async {
    if (_isFilePickerActive) {
      // Return if file picker is already active
      return;
    }

    setState(() {
      _isFilePickerActive = true;
    });

    try {
      final result = await FilePicker.platform.pickFiles();
      if (result != null) {
        final path = result.files.single.path;
        setState(() {
          pickedFile = result.files.first;
          file = File(path!);
        });

        // specify your folder name
        final storage =
            FirebaseStorage.instance.ref('Public/${pickedFile!.name}');
        await storage.putFile(file!);
      }
    } finally {
      setState(() {
        _isFilePickerActive = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        toolbarHeight: 100,
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('D.R.A'),
            Text(
              'Département Relationnél Administratif',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
            )
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const Text(
                'Etablissement Public',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextFormField(
                      validator: (value) =>
                          value == '' ? "please enter a value" : null,
                      controller: _champController,
                      decoration: InputDecoration(
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.indigo),
                          ),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          fillColor: Colors.white70,
                          filled: true,
                          hintText: 'Champ',
                          suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _objController.clear();
                                });
                              },
                              icon: const Icon(Icons.clear))),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      validator: (value) =>
                          value!.isEmpty ? "please enter a value" : null,
                      controller: _objController,
                      decoration: InputDecoration(
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.indigo),
                          ),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          fillColor: Colors.white70,
                          filled: true,
                          hintText: 'Objet',
                          suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _objController.clear();
                                });
                              },
                              icon: const Icon(Icons.clear))),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      validator: (value) =>
                          value == '' ? "please enter a value" : null,
                      controller: _sujetController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.indigo),
                        ),
                        border: const OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10))),
                        hintText: 'Sujet',
                        fillColor: Colors.white70,
                        filled: true,
                        suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _sujetController.clear();
                              });
                            },
                            icon: const Icon(Icons.clear)),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                pickFile();
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade300,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            if (pickedFile != null) Text(pickedFile!.name)
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: () {
                        _formKey.currentState!.validate();
                        //insertData();
                      },
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13)),
                          elevation: 0,
                          minimumSize: const Size(300, 50),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 10),
                          backgroundColor: Colors.blue.shade600),
                      child: const Text("Send Form"),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
