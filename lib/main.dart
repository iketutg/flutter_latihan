import 'package:flutter/material.dart';
import 'package:flutter_latihan/pages/ui_designs/design_datail_catalog.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "My Application Flutter", home: DesignDetailCatalog());
  }
}
