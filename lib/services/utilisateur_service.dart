import '../models/utilisateur.dart';

// Liste des comptes, avec un compte de test
List<Utilisateur> listeUtilisateurs = [
  Utilisateur(
    nomComplet: 'Lyes Idjourdikane',
    email: 'lyes@test.com',
    motDePasse: '12345678',
  ),
];

// Utilisateur actuellement connecté (null si personne)
Utilisateur? utilisateurConnecte;

// Ajoute un compte lors de l'inscription
void ajouterUtilisateur(Utilisateur utilisateur) {
  listeUtilisateurs.add(utilisateur);
}

// Retourne l'utilisateur si l'email et le mot de passe sont bons, sinon null
Utilisateur? verifierConnexion(String email, String motDePasse) {
  for (Utilisateur utilisateur in listeUtilisateurs) {
    if (utilisateur.email == email && utilisateur.motDePasse == motDePasse) {
      return utilisateur;
    }
  }
  return null;
}