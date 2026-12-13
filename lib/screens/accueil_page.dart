import 'package:flutter/material.dart';
import '../models/chalet.dart';
import '../services/chalet_service.dart';
import '../services/utilisateur_service.dart';
import '../widgets/carte_chalet.dart';
import 'recherche_page.dart';
import 'mes_reservations_page.dart';
import 'favoris_page.dart';
import 'profil_page.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pause Sauvage'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(Icons.event_note),
            tooltip: 'Mes réservations',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MesReservationsPage()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.favorite),
            tooltip: 'Mes favoris',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavorisPage()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.person),
            tooltip: 'Mon profil',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Bonjour ${utilisateurConnecte!.nomComplet}',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          Text(
            'Découvrez votre refuge',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/banniere.jpg',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RecherchePage()),
                  );
                },
                child: Text('RECHERCHER'),
              ),
            ],
          ),
          SizedBox(height: 25),
          Text(
            'Catégories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/foret.jpg'),
                  ),
                  SizedBox(height: 5),
                  Text('Chalets en forêt'),
                ],
              ),
              Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage('assets/images/bord_eau.jpg'),
                  ),
                  SizedBox(height: 5),
                  Text("Chalets au bord de l'eau"),
                ],
              ),
            ],
          ),
          SizedBox(height: 25),
          Text(
            'Chalets populaires',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          for (Chalet chalet in listeChalets) CarteChalet(chalet),
        ],
      ),
    );
  }
}