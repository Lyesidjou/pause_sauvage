import 'package:flutter/material.dart';
import '../models/reservation.dart';
import 'accueil_page.dart';

class ConfirmationPage extends StatelessWidget {
  final Reservation reservation;

  const ConfirmationPage(this.reservation, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Confirmation'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 100),
            SizedBox(height: 20),
            Text(
              'Réservation confirmée !',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reservation.chalet.nom,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text('Arrivée : ${reservation.dateArrivee}'),
                    Text('Nombre de nuits : ${reservation.nbNuits}'),
                    Text('Voyageurs : ${reservation.nbVoyageurs}'),
                    SizedBox(height: 10),
                    Text(
                      'Total payé : ${reservation.calculerTotal()} \$',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => AccueilPage()),
                  (route) => false,
                );
              },
              child: Text("Retour à la page d'accueil"),
            ),
          ],
        ),
      ),
    );
  }
}