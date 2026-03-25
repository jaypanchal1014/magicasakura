import 'package:flutter/material.dart';
import 'package:flutter_magicasakura/flutter_magicasakura.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: SakuraAnimation(
          speed: 0.02,
          petalCount: 20,
          petalSize: 10,
          rotationType: SakuraRotationType.circular,
          windStrength: 0.5,
          petalColors: [
            Colors.black,
            Colors.pink,
            Colors.yellow,
            Colors.deepOrange,
          ],
        ),
      ),
    );
  }
}
