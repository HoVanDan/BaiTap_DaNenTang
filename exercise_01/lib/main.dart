import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: Center(
            child: Text(
              'I am Rich ',
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),
          ),
        ),
        body: Center(
          child: Image.asset(
            'assets/images/CoVN.jpg',
            fit: BoxFit.cover,
            width: 450,
            height: 270,
          ),
        ),
      ),
    );
  }
}
