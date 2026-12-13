import '../models/reservation.dart';

List<Reservation> listeReservations = [];

void ajouterReservation(Reservation reservation) {
  listeReservations.add(reservation);
}

void modifierReservation(int index, Reservation reservation) {
  listeReservations[index] = reservation;
}

void supprimerReservation(int index) {
  listeReservations.removeAt(index);
}