import 'package:flutter/material.dart';
import 'package:pertemuaan_1/main.dart';

void main() => runApp(MyWidget());

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pinkAccent,
          title: Text("Politeknik Negeri Padang"),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Nama: Yudri Yani",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 163, 56, 56),
              ),
            ),
            Text(
              "Kelas: 2A",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 226, 161, 161),
              ),
            ),
            Text(
              "Nim: 2401162013",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 223, 141, 141),
              ),
            ),
            Text(
              "Prodi:sistem Informasi",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 238, 157, 157),
              ),
            ),
            Text(
              "Jurusan:Teknologi Informasi",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 219, 142, 142),
              ),
            ),
            Text(
              "PSDKU Tanah Datar",
              style: TextStyle(
                fontSize: 30,
                color: const Color.fromARGB(221, 214, 141, 141),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
