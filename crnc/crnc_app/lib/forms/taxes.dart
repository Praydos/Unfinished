import 'dart:io';

//import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

List<String> impots = [
  'impots1',
  'impots2',
  'impots3',
  'impots4',
  'impots5',
  'impots6'
];
List<String> tgr = ['TGR1', 'TGR2', 'TGR3'];
List<String> communes = ['Communes1', 'Communes2', 'Communes3'];

class Taxes extends StatefulWidget {
  const Taxes({super.key});
  @override
  State<Taxes> createState() {
    return _TaxesState();
  }
}

class _TaxesState extends State<Taxes> {
  String? selectedValue = null;
  List<String> dropDownList = impots;
  int? radioValue = 1;
  final _objController = TextEditingController();
  final _sujetController = TextEditingController();
  PlatformFile? pickedFile;
  File? file;
  final _formKey = GlobalKey<FormState>();

  Future<void> sendEmailNotification() async {
    final smtpServer = gmail(
      'crnc.contact@gmail.com', // Use your Gmail email here
      'karimdicton@159', // Use an environment variable for the password
    );

    final message = Message()
      ..from = const Address('crnc.contact@gmail.com', 'crnc')
      ..recipients.add(
          'chafik.anasotaku@gmail.com') // Set the department's email address
      ..subject = 'New Form Submission'
      ..text = 'A new form has been submitted:\n\n';

    try {
      await send(message, smtpServer);
      print('Email notification sent');
    } catch (e) {
      print('Error sending email notification: $e');
    }
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result == null) return;
    final path = result.files.single.path;
    setState(() {
      pickedFile = result.files.first;
      file = File(path!);
    });

    final storage = FirebaseStorage.instance
        .ref('Impots/${pickedFile!.name}'); //pickedFile!.name
    await storage.putFile(file!);
  }

  // void sendFiles() async {
  //   final storage = FirebaseStorage.instance.ref();
  //   final image = storage.child('gs://dumbauth.appspot.com/files');
  //   final dashImage = image.child("dadas.png");
  //   final fil = file;
  //   await dashImage.putFile(fil!);
  // }

  Future<void> insertData() async {
    String uri = "http://192.168.100.145/crnc/insert.php";

    if (selectedValue == null ||
        _objController.text.isEmpty ||
        _sujetController.text.isEmpty) {
      _formKey.currentState!.validate();
    } else {
      var res = await http.post(Uri.parse(uri), body: {
        'region': selectedValue,
        'objet': _objController.text,
        'sujet': _sujetController.text,
        'nom': getDisplayName(),
        //'files': fileContent,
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
    // String fileContent = await file!.readAsString();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        toolbarHeight: 100,
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        title: const Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('D.R.A'),
            Text(
              'Département Relationnél Administratif',
              style: TextStyle(fontSize: 14),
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
                'Impots-TGR-Communes',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Radio(
                      value: 1,
                      groupValue: radioValue,
                      onChanged: (value) {
                        setState(() {
                          radioValue = value;
                          if (radioValue == 1) {
                            dropDownList = impots;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('IMPOTS'),
                    Radio(
                      value: 2,
                      groupValue: radioValue,
                      onChanged: (value) {
                        setState(() {
                          radioValue = value;
                          if (radioValue == 2) {
                            dropDownList = tgr;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('TGR'),
                    Radio(
                      value: 3,
                      groupValue: radioValue,
                      onChanged: (value) {
                        setState(() {
                          radioValue = value;
                          if (radioValue == 3) {
                            dropDownList = communes;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('Communes'),
                  ],
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                          border: Border.all(
                            color: Colors.grey,
                            //width: double.infinity,
                          )),
                      child: DropdownButtonFormField(
                        validator: (value) =>
                            value == null ? " please select a value" : null,
                        menuMaxHeight: 200,
                        isExpanded: true,
                        // underline: Container(
                        //   height: 0,
                        // ),
                        value: selectedValue, //dropDownList
                        items: dropDownList.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedValue = newValue;
                          });
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      validator: (value) =>
                          value!.isEmpty ? "please entre a value" : null,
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
                          value!.isEmpty ? "please entre a value" : null,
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
                        insertData();
                        sendEmailNotification();
                        //sendFiles();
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
