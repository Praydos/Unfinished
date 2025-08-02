import 'dart:ui';

import 'package:crnc_app/forms/contact.dart';
import 'package:flutter/material.dart';

class ItemNotification extends StatefulWidget {
  const ItemNotification({super.key});

  //final String text;

  @override
  State<ItemNotification> createState() => _ItemNotificationState();
}

class _ItemNotificationState extends State<ItemNotification> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(5),
      width: 300,
      //height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.indigo.shade400, Colors.blue]),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        color: Colors.grey.shade200,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // row 2 items
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // text
              const Text(
                "Objet du Plainte",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ), //changabale

              //icon
              //delete the item itself
              //this the i want you to make an action that delete the item itself
              IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.white,
                  ))
            ],
          ),

          // text // id

          const Text(
            "Plainte N 65162",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),

          //row 3 butten expantiontiles

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 3 buttons
              // suivi ? detaile ?
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Stack(
                          children: <Widget>[
                            // Blurred background
                            Positioned.fill(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                    sigmaX: 20.0, sigmaY: 20.0),
                                child: Container(
                                  color: Colors.indigo.shade100.withOpacity(
                                      0.5), // Adjust the opacity as needed
                                ),
                              ),
                            ),
                            // Dialog content
                            AlertDialog(
                              title: const Text('Objet du plainte'),
                              content: const Text(
                                  'Sujet du plainte lorem ipsum jnjnjub ffuuhzb'),
                              actions: <Widget>[
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('Close'),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text("suivi")),

              // telecharger ? a discuter
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {},
                  child: const Text("Plainte")),

              // aide --> contact page
              ElevatedButton(
                  style: ButtonStyle(
                      shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)))),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Contact()));
                  },
                  child: const Text("Aide")),
            ],
          ),
        ],
      ),
    );
  }
}
