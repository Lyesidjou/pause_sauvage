import 'package:flutter/material.dart';
import '../models/reservation.dart';
import '../services/reservation_service.dart';
import 'reservation_page.dart';

class MesReservationsPage extends StatefulWidget {
  const MesReservationsPage({super.key});

  @override
  State<MesReservationsPage> createState() => _MesReservationsPageState();
}

class _MesReservationsPageState extends State<MesReservationsPage> {
  void confirmerSuppression(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: Text(
            'Voulez-vous annuler la réservation du ${listeReservations[index].chalet.nom} ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Non'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  supprimerReservation(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Réservation annulée')),
                );
              },
              child: const Text('Oui, annuler'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mes réservations')),
      body: listeReservations.isEmpty
          ? Center(child: Text('Aucune réservation pour le moment'))
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: listeReservations.length,
              itemBuilder: (context, index) {
                Reservation reservation = listeReservations[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(reservation.chalet.image),
                    ),
                    title: Text(
                      reservation.chalet.nom,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${reservation.dateArrivee} - ${reservation.nbNuits} nuits - ${reservation.nbVoyageurs} voyageurs\nTotal : ${reservation.calculerTotal()} \$',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ReservationPage(reservation.chalet, index: index),
                              ),
                            );
                            setState(() {});
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            confirmerSuppression(index);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}