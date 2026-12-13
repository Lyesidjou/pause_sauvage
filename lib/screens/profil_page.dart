import 'package:flutter/material.dart';
import '../services/chalet_service.dart';
import '../services/reservation_service.dart';
import '../services/utilisateur_service.dart';
import 'connexion_page.dart';
import 'favoris_page.dart';
import 'mes_reservations_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  void confirmerDeconnexion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Voulez-vous vraiment vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                utilisateurConnecte = null;
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => ConnexionPage()),
                  (route) => false,
                );
              },
              child: const Text('Se déconnecter'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mon profil')),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(height: 20),
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.green[800],
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          SizedBox(height: 15),
          Text(
            utilisateurConnecte!.nomComplet,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            utilisateurConnecte!.email,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 30),
          Card(
            child: ListTile(
              leading: Icon(Icons.event_note, color: Colors.blue),
              title: Text('Mes réservations'),
              trailing: Text('${listeReservations.length}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MesReservationsPage()),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.favorite, color: Colors.red),
              title: Text('Mes favoris'),
              trailing: Text('${getFavoris().length}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FavorisPage()),
                );
              },
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              confirmerDeconnexion(context);
            },
            child: Text('Déconnexion'),
          ),
        ],
      ),
    );
  }
}