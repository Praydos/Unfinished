import 'package:flutter/material.dart';

class MyContainer2 extends StatelessWidget {
  const MyContainer2({super.key, required this.name, required this.nbrSem});
  final String name;
  final String nbrSem;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(name),
        Row(
          children: [
            // details

            //update

            //delete
          ],
        )
      ],
    );
  }
}
