import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        foregroundColor: Colors.white,
        backgroundColor: Colors.indigo,
        title: const Text('Nous Contact'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const Image(image: AssetImage("assets/images/contact.jpg")),
              const SizedBox(height: 30),
              const Text(
                'Prendre Contact',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 34),
              ),
              const Text(
                "Besoin d'aide ou d'informations supplémentaires ?",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                  onPressed: () async {
                    final Uri url = Uri(scheme: 'tel', path: "0770357499");
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      elevation: 0,
                      minimumSize: const Size(300, 20),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 10),
                      backgroundColor: Colors.blue.shade600),
                  child: const Text(
                    "0660755792",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  )),
              const SizedBox(height: 10),
              ElevatedButton(
                  onPressed: () async {
                    String? encodeQueryParameters(Map<String, String> params) {
                      return params.entries
                          .map((MapEntry<String, String> e) =>
                              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                          .join('&');
                    }

                    final Uri emailUri = Uri(
                      scheme: 'mailto',
                      path: "crnc.contact@gmail.com",
                      query: encodeQueryParameters(<String, String>{
                        'subject': 'Example Subject & Symbols are allowed!',
                      }),
                    );
                    await launchUrl(emailUri);
                    // if (await canLaunchUrl(emailUri)) {
                    //   await launchUrl(emailUri);
                    // }
                  },
                  style: ElevatedButton.styleFrom(
                      elevation: 0,
                      minimumSize: const Size(300, 20),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 10),
                      backgroundColor: Colors.blue.shade600),
                  child: const Text(
                    "crnc.contact@gmail.com",
                    style: TextStyle(fontSize: 18),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
