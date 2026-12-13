import 'package:flutter/material.dart';
import '../models/chalet.dart';
import '../models/reservation.dart';
import '../services/reservation_service.dart';
import 'confirmation_page.dart';

class ReservationPage extends StatefulWidget {
  final Chalet chalet;
  final int? index;

  const ReservationPage(this.chalet, {this.index, super.key});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final _formKey = GlobalKey<FormState>();
  final _dateController = TextEditingController();
  final _nuitsController = TextEditingController();
  final _voyageursController = TextEditingController();
  int nbNuits = 0;

  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      Reservation ancienne = listeReservations[widget.index!];
      _dateController.text = ancienne.dateArrivee;
      _nuitsController.text = ancienne.nbNuits.toString();
      _voyageursController.text = ancienne.nbVoyageurs.toString();
      nbNuits = ancienne.nbNuits;
    }
  }

  @override
  Widget build(BuildContext context) {
    int prixNuits = widget.chalet.prix * nbNuits;
    int total = prixNuits + 40;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.index == null
              ? 'Réserver ${widget.chalet.nom}'
              : 'Modifier la réservation',
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _dateController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Date d'arrivée",
                  hintText: 'ex. 12 octobre',
                  prefixIcon: Icon(Icons.calendar_month),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ce champ est obligatoire';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _nuitsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nombre de nuits',
                  prefixIcon: Icon(Icons.nights_stay),
                ),
                onChanged: (value) {
                  setState(() {
                    nbNuits = int.tryParse(value) ?? 0;
                  });
                },
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) < 1) {
                    return 'Entrez un nombre de nuits valide';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _voyageursController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Nombre de voyageurs',
                  prefixIcon: Icon(Icons.people),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) < 1) {
                    return 'Entrez un nombre de voyageurs valide';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('$nbNuits nuits x ${widget.chalet.prix} \$'),
                          Text('$prixNuits \$'),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Frais de service'),
                          Text('40 \$'),
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '$total \$',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Reservation nouvelleReservation = Reservation(
                      chalet: widget.chalet,
                      dateArrivee: _dateController.text,
                      nbNuits: int.parse(_nuitsController.text),
                      nbVoyageurs: int.parse(_voyageursController.text),
                    );
                    if (widget.index == null) {
                      ajouterReservation(nouvelleReservation);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConfirmationPage(nouvelleReservation),
                        ),
                      );
                    } else {
                      modifierReservation(widget.index!, nouvelleReservation);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Réservation modifiée')),
                      );
                      Navigator.pop(context);
                    }
                  }
                },
                child: Text(widget.index == null ? 'CONFIRMER' : 'ENREGISTRER'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}