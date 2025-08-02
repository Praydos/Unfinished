import 'package:flutter/material.dart';

class ItemDumb extends StatefulWidget {
  const ItemDumb({super.key, required this.type});
  final String type;

  //final String text;

  @override
  State<ItemDumb> createState() => _ItemItemDumbState();
}

class _ItemItemDumbState extends State<ItemDumb> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          expanded = !expanded;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.all(5),
        width: 300,
        height: expanded && widget.type == "plainte" ? 200 : 100,
        decoration: BoxDecoration(
          gradient:
              LinearGradient(colors: [Colors.indigo.shade400, Colors.blue]),
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: Colors.grey.shade200,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // column 2 text

                const Column(
                  children: [
                    Text(
                      "Plainte/C",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      "N 000000",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),

                //column 2 text

                const Column(
                  children: [
                    Text(
                      "Date",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      "01-01-0001",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),

                //button
                ElevatedButton(
                    style: ButtonStyle(
                        shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13)))),
                    onPressed: () {},
                    child: Text(
                      "Piece",
                      style: TextStyle(color: Colors.blue.shade300),
                    ))
              ],
            ),
            const SizedBox(height: 10),
            if (expanded && widget.type == "plainte")
              const Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(
                  Icons.timer,
                  color: Colors.white,
                  size: 35,
                ),
                SizedBox(width: 5),
                Text(
                  "Rest 8 Jour",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                )
              ]),
          ],
        ),
      ),
    );
  }
}
