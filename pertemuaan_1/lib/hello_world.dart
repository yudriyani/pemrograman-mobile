import 'package:flutter/material.dart';

// void main() {
//   runApp(new MyApp());
// }

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("aplikasi hello world"),
        ),
        body: Center(
          child: Text(
            "hello world",
            style: TextStyle(fontSize: 8, color: Colors.black87),
          ),
        ),
      ),
    );
  }
}
