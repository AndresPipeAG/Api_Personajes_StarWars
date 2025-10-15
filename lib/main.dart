import 'package:flutter/material.dart';
import 'ui/character_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personajes de Star Wars',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CharacterScreen(),
    );
  }
}
