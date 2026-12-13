import 'package:flutter/material.dart';
import '../models/chalet.dart';
import 'reservation_page.dart';

class DetailPage extends StatefulWidget {
  final Chalet chalet;

  const DetailPage(this.chalet, {super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.chalet.nom),
        actions: [
          IconButton(
            icon: Icon(
              widget.chalet.estFavori ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                widget.chalet.estFavori = !widget.chalet.estFavori;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    widget.chalet.estFavori
                        ? 'Ajouté aux favoris'
                        : 'Retiré des favoris',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          Image.asset(
            widget.chalet.image,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chalet.nom,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.chalet.ville,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber),
                    Text(' ${widget.chalet.note} (${widget.chalet.nbAvis} avis)'),
                    Spacer(),
                    Text(
                      '${widget.chalet.prix} \$/nuit',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  'Description',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(widget.chalet.description),
                SizedBox(height: 20),
                Text(
                  'Équipements',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Wrap(
                  spacing: 8,
                  children: [
                    for (String equipement in widget.chalet.equipements)
                      Chip(label: Text(equipement)),
                  ],
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReservationPage(widget.chalet),
                        ),
                      );
                    },
                    child: Text('RÉSERVER'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}