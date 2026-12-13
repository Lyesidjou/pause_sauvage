import 'package:flutter/material.dart';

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
      home: Scaffold(
        appBar: AppBar(title: Text('Pause Sauvage')),
        body: Center(child: Text('Bienvenue sur Pause Sauvage !')),
      ),
    );
  }
}