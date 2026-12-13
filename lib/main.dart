import 'package:flutter/material.dart';
import 'screens/connexion_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pause Sauvage',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: ConnexionPage(),
    );
  }
}