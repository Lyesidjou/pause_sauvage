import '../models/reservation.dart';

// Liste des réservations gardée en mémoire
List<Reservation> listeReservations = [];

// Ajoute une nouvelle réservation
void ajouterReservation(Reservation reservation) {
  listeReservations.add(reservation);
}

// Remplace la réservation à la position index
void modifierReservation(int index, Reservation reservation) {
  listeReservations[index] = reservation;
}

// Supprime la réservation à la position index
void supprimerReservation(int index) {
  listeReservations.removeAt(index);
}