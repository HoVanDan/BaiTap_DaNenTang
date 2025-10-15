import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Xúc Xắc',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DiceRollerPage(),
    );
  }
}

class DiceRollerPage extends StatefulWidget {
  const DiceRollerPage({super.key});

  @override
  State<DiceRollerPage> createState() => _DiceRollerPageState();
}

class _DiceRollerPageState extends State<DiceRollerPage> {
  int leftdice = 1;
  int rightdice = 1;

  void randomDice() {
    setState(() {
      leftdice = Random().nextInt(5) + 1;
      rightdice = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("DicePage")),
        backgroundColor: Colors.yellow,
      ),
      backgroundColor: Colors.cyan,
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 250),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Image.asset('assets/images/dice$leftdice.png',width: 100,height: 200,fit: BoxFit.cover,),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Image.asset('assets/images/dice$rightdice.png',width: 100,height: 200,fit: BoxFit.cover,),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            ElevatedButton(
              onPressed: randomDice,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 20,
                ),
                textStyle: const TextStyle(fontSize: 20),
              ),
              child: Text(
                'TUNG',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
