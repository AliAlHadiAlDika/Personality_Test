import 'package:flutter/material.dart';
import 'personality_test_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personality Test',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Scaffold(body: PersonalityTestApp()),
    );
  }
}
