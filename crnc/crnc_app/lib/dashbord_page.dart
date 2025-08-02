//import 'package:crnc/intro_page.dart';
import 'package:crnc_app/widgets/item_dashboard.dart';
//import 'package:crnc_app/widgets/my_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:crnc/intro_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/services.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void signOut() async {
    await FirebaseAuth.instance.signOut();
    print('User signed out successfully');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(50),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 50),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 30),
                  title: Text('D.R.A',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(color: Colors.white)),
                  subtitle: Text('Département Relationnél Administratif',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: Colors.white54)),
                ),
                const SizedBox(height: 30)
              ],
            ),
          ),
          Container(
            color: Colors.indigo,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(200))),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 40,
                mainAxisSpacing: 30,
                children: [
                  // itemDashboard('Videos', CupertinoIcons.play_rectangle,
                  //     Colors.deepOrange),
                  // itemDashboard(
                  //     'Analytics', CupertinoIcons.graph_circle, Colors.green),
                  ItemDashboard(
                      title: 'Etablissment Public',
                      background: Colors.purple,
                      iconData: CupertinoIcons.person_2,
                      nextScreen: "public-page"),
                  ItemDashboard(
                      title: 'ANCFC/CF',
                      background: Colors.brown,
                      iconData: CupertinoIcons.chat_bubble_2,
                      nextScreen: "ancrc-page"), //"bank-page"
                  // itemDashboard('Assurances & bank',
                  //     CupertinoIcons.chat_bubble_2, Colors.brown),
                  ItemDashboard(
                      title: '  Impots',
                      background: Colors.indigo,
                      iconData: CupertinoIcons.money_dollar_circle,
                      nextScreen: "taxes-page"),
                  // itemDashboard('Revenue', CupertinoIcons.money_dollar_circle,
                  //     Colors.indigo),
                  ItemDashboard(
                      title: 'Assurances & banques',
                      background: Colors.teal,
                      iconData: CupertinoIcons.add_circled,
                      nextScreen: "bank-page"), //'Assurances & bank'
                  // itemDashboard(
                  //     'Upload', CupertinoIcons.add_circled, Colors.teal),
                  ItemDashboard(
                      title: 'About',
                      background: Colors.blue,
                      iconData: CupertinoIcons.question_circle,
                      nextScreen: "about-page"),

                  ItemDashboard(
                      title: 'Contact',
                      background: Colors.pinkAccent,
                      iconData: CupertinoIcons.phone,
                      nextScreen: "contact-page"),
                ],
              ),
            ),
          ),
          // const SizedBox(height: 30),
          // MyButton(
          //   onTap: signOut,
          //   text: "Log Out",
          // )
          //const SizedBox(height: 20)
        ],
      ),
    );
  }

//   itemDashboard(String title, IconData iconData, Color background) =>
//       GestureDetector(
//         onTap: () => Navigator.push(context,
//             MaterialPageRoute(builder: (context) => const IntroPage())),
//         child: Container(
//           decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//               boxShadow: [
//                 BoxShadow(
//                     offset: const Offset(0, 5),
//                     color: Theme.of(context).primaryColor.withOpacity(.2),
//                     spreadRadius: 2,
//                     blurRadius: 5)
//               ]),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: background,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(iconData, color: Colors.white)),
//               const SizedBox(height: 8),
//               Text(
//                 title.toUpperCase(),
//                 style: Theme.of(context).textTheme.titleMedium,
//                 textAlign: TextAlign.center,
//               )
//             ],
//           ),
//         ),
//       );
}
