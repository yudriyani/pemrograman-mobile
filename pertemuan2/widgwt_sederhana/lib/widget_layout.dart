import 'package:flutter/material.dart';

// void main() {
//   runApp(const HomePage());
// }

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[800],
          leading: const Icon(Icons.home),
          title: const Text('Flutter Layout'),
        ),

        // YANG DIMODIFIKASI
        body: Container(
          margin: const EdgeInsets.all(10.0), // CODE BARU UNTUK MENGATUR MARGIN
          child: Column(
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Icon(Icons.archive),
                  Text(
                    'Artikel Terbaru',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              Card(
                child: Column(
                  children: <Widget>[
                    Image.network(
                      'https://lh3.googleusercontent.com/gps-cs-s/AHRPTWkUWEnTn1Dqlw8UQkNr3nppG1pr44iq73mFNU677p9pdXCvyEHX6eRalkcVKg--c72GB29cHzHwkUnF-p6PvvsqrjPK9tdA1KW8kwodKqJOksydpxKUc5ij-MNzJKWAfxgDIgHp=s680-w680-h510-rw',
                    ),
                    const Text('Shanghai Disneyland Park'),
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
