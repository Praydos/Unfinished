import 'package:crnc_app/widgets/item_dumb.dart';
import 'package:crnc_app/widgets/item_notification.dart';
import 'package:crnc_app/widgets/my_botton_2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

//recieve data
//handel data
//add it to a list

//add list of item notification history
//update the list after recieving new data
//remove items from history

//add list of item notification inbox
//update the list after recieving new data

// initialization
String blockTitle = "Historique des Plainte";
String widgetname = "envoi";
bool isClicked1 = true;
bool isClicked2 = false;
Widget block = const Expanded(
  child: SingleChildScrollView(
    child: Column(
      children: [
        ItemNotification(),
        ItemNotification(),
        ItemNotification(),
      ],
    ),
  ),
);

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});
  @override
  State<NotificationPage> createState() {
    return _NotificationPageState();
  }
}

class _NotificationPageState extends State<NotificationPage> {
  //function that controll the widget that display the notification items
  void onChangeWidget(widgetname) {
    if (widgetname == "envoi") {
      blockTitle = "Historique des Plainte";
      setState(() {
        block = const Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ItemNotification(),
                ItemNotification(),
                ItemNotification(),
              ],
            ),
          ),
        );
      });
    } else if (widgetname == "recoi") {
      blockTitle = "Boîte de Réception";
      setState(() {
        block = const Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ItemDumb(
                  type: "plainte",
                ),
                ItemDumb(
                  type: "",
                ),
                ItemDumb(
                  type: "plainte",
                ),
                ItemDumb(
                  type: "",
                ),
                ItemDumb(
                  type: "plainte",
                ),
                ItemDumb(
                  type: "",
                ),
              ],
            ),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //app bar
        appBar: AppBar(
          toolbarHeight: 100,
          backgroundColor: Colors.white,
          title: const Text(
            "Boîte de Dialogue",
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
          ),
          centerTitle: true,
          leading: IconButton(
              // refresh the page
              onPressed: () {
                setState(() {});
              },
              icon: const Icon(Icons.refresh)),
        ),
        //body
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Row 2 buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyButton2(
                  clicked: isClicked1,
                  title: "Historique",
                  onChangeWidget: () {
                    onChangeWidget("envoi");
                    setState(() {
                      isClicked2 = false;
                      isClicked1 = true;
                    });
                  },
                ),
                const SizedBox(width: 15),
                MyButton2(
                  clicked: isClicked2,
                  title: "Reception",
                  onChangeWidget: () {
                    onChangeWidget("recoi");
                    setState(() {
                      isClicked1 = false;
                      isClicked2 = true;
                    });
                  },
                )
              ],
            ),
            const SizedBox(height: 20),

            //text
            Text(
              blockTitle,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 20),

            //scrollview
            block,
          ],
        ),
      ),
    );
  }
}
