import 'package:flutter/material.dart';
import '../models/chalet.dart';
import '../widgets/carte_chalet.dart';

class ResultatsPage extends StatelessWidget {
  final List<Chalet> resultats;

  const ResultatsPage(this.resultats, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Résultats (${resultats.length})')),
      body: resultats.isEmpty
          ? Center(child: Text('Aucun chalet ne correspond à votre recherche'))
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: resultats.length,
              itemBuilder: (context, index) {
                return CarteChalet(resultats[index]);
              },
            ),
    );
  }
}