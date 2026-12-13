import 'chalet.dart';

class Reservation {
  Chalet chalet;
  String dateArrivee;
  int nbNuits;
  int nbVoyageurs;

  Reservation({
    required this.chalet,
    required this.dateArrivee,
    required this.nbNuits,
    required this.nbVoyageurs,
  });

  int calculerTotal() {
    return chalet.prix * nbNuits + 40;
  }
}