import 'package:flutter/material.dart';
import 'package:flutter_latihan/animation/animation_main.dart';
import 'package:flutter_latihan/full/form_login.dart';

void main() {
  runApp(const AnimationHome());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My Application Flutter",
      theme: ThemeData(
        primarySwatch: Colors.blue,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
        ),
      ),
      home: LoginPage(),
    );
  }
}
