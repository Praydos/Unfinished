import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';

const List<String> bank = ['bank1', 'bank2', 'bank3'];
const List<String> cdg = ['cdg1', 'cdg2', 'cdg3'];
const List<String> assurance = ['assurance1', 'assurance2', 'assurance3'];

class Bank extends StatefulWidget {
  const Bank({super.key});
  @override
  State<Bank> createState() {
    return _BankState();
  }
}

class _BankState extends State<Bank> {
  String? selectedValue;
  final _objController = TextEditingController();
  final _sujetController = TextEditingController();
  List<String> dropDownList = bank;
  int? radioValue = 1;
  PlatformFile? pickedFile;
  File? file;
  final _formKey = GlobalKey<FormState>();

  Future<void> insertData() async {
    String uri = "http://192.168.100.145/crnc/bank.php";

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
        .ref('bank/${pickedFile!.name}'); //pickedFile!.name
    await storage.putFile(file!);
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const Text(
                'Bank & Assurances',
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
                            dropDownList = bank;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('Banques'),
                    Radio(
                      value: 2,
                      groupValue: radioValue,
                      onChanged: (value) {
                        setState(() {
                          radioValue = value;
                          if (radioValue == 2) {
                            dropDownList = cdg;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('CDG'),
                    Radio(
                      value: 3,
                      groupValue: radioValue,
                      onChanged: (value) {
                        setState(() {
                          radioValue = value;
                          if (radioValue == 3) {
                            dropDownList = assurance;
                            selectedValue = null;
                          }
                        });
                      },
                    ),
                    const Text('Assurances'),
                  ],
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //const SizedBox(height: 30),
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
                        value: selectedValue,
                        items: dropDownList.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue1) {
                          setState(() {
                            selectedValue = newValue1;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      validator: (value) =>
                          value!.isEmpty ? " please enter a value" : null,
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
                          value!.isEmpty ? " please enter a value" : null,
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

                    //if (pickedFile != null) Text(pickedFile!.name),
                    ElevatedButton(
                      onPressed: () {
                        insertData();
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
                    // const SizedBox(height: 20),
                    // const SizedBox(height: 20),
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
