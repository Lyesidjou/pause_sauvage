import 'package:flutter/material.dart';
import '../models/chalet.dart';
import '../services/chalet_service.dart';
import 'resultats_page.dart';

class RecherchePage extends StatefulWidget {
  const RecherchePage({super.key});

  @override
  State<RecherchePage> createState() => _RecherchePageState();
}

class _RecherchePageState extends State<RecherchePage> {
  final _destinationController = TextEditingController();
  List<String> equipementsChoisis = [];
  double prixMax = 150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recherche')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          TextFormField(
            controller: _destinationController,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Destination',
              hintText: 'Ville ou nom du chalet',
              prefixIcon: Icon(Icons.location_on),
            ),
          ),
          SizedBox(height: 25),
          Text(
            'Équipements',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          for (String equipement in ['SPA', 'FOYER', 'WI-FI', 'ANIMAUX'])
            CheckboxListTile(
              title: Text(equipement),
              value: equipementsChoisis.contains(equipement),
              onChanged: (valeur) {
                setState(() {
                  if (valeur == true) {
                    equipementsChoisis.add(equipement);
                  } else {
                    equipementsChoisis.remove(equipement);
                  }
                });
              },
            ),
          SizedBox(height: 15),
          Text(
            'Prix max : ${prixMax.toInt()} \$',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Slider(
            value: prixMax,
            min: 50,
            max: 200,
            divisions: 15,
            label: '${prixMax.toInt()} \$',
            onChanged: (valeur) {
              setState(() {
                prixMax = valeur;
              });
            },
          ),
          SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {
              List<Chalet> resultats = rechercherChalets(
                _destinationController.text,
                equipementsChoisis,
                prixMax.toInt(),
              );
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ResultatsPage(resultats)),
              );
            },
            child: Text('RECHERCHER'),
          ),
        ],
      ),
    );
  }
}