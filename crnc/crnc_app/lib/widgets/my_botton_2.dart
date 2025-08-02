import 'package:flutter/material.dart';

class MyButton2 extends StatelessWidget {
  const MyButton2(
      {super.key,
      required this.title,
      required this.onChangeWidget,
      required this.clicked});

  final String title;
  final void Function() onChangeWidget;
  final bool clicked;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))),
        minimumSize: const MaterialStatePropertyAll(
          Size(135, 55),
        ),
        elevation: const MaterialStatePropertyAll(0),
        backgroundColor: MaterialStatePropertyAll(
            clicked ? Colors.indigo[400] : Colors.indigo.shade100),
        foregroundColor: const MaterialStatePropertyAll(Colors.white),
      ),
      onPressed: onChangeWidget,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
