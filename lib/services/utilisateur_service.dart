import '../models/utilisateur.dart';

List<Utilisateur> listeUtilisateurs = [
  Utilisateur(
    nomComplet: 'Lyes Idjourdikane',
    email: 'lyes@test.com',
    motDePasse: '12345678',
  ),
];

Utilisateur? utilisateurConnecte;

void ajouterUtilisateur(Utilisateur utilisateur) {
  listeUtilisateurs.add(utilisateur);
}

Utilisateur? verifierConnexion(String email, String motDePasse) {
  for (Utilisateur utilisateur in listeUtilisateurs) {
    if (utilisateur.email == email && utilisateur.motDePasse == motDePasse) {
      return utilisateur;
    }
  }
  return null;
}