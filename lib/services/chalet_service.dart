import '../models/chalet.dart';

// Liste des chalets disponibles, gardée en mémoire
List<Chalet> listeChalets = [
  Chalet(
    nom: 'Chalet Aurore',
    categorie: 'Forêt',
    ville: 'Mont-Tremblant',
    prix: 120,
    note: 4.8,
    nbAvis: 24,
    image: 'assets/images/aurore.jpg',
    description: 'Chalet chaleureux au cœur de la forêt, idéal pour se ressourcer.',
    equipements: ['SPA', 'FOYER', 'WI-FI'],
  ),
  Chalet(
    nom: 'Refuge du lac',
    categorie: "Bord de l'eau",
    ville: 'Lac-Supérieur',
    prix: 95,
    note: 4.6,
    nbAvis: 18,
    image: 'assets/images/refuge_lac.jpg',
    description: 'Petit refuge paisible avec une vue magnifique sur le lac.',
    equipements: ['FOYER', 'ANIMAUX'],
  ),
  Chalet(
    nom: 'Lac Bleu',
    categorie: "Bord de l'eau",
    ville: 'Saint-Donat',
    prix: 95,
    note: 4.5,
    nbAvis: 12,
    image: 'assets/images/lac_bleu.jpg',
    description: "Chalet au bord de l'eau avec quai privé et kayaks.",
    equipements: ['WI-FI', 'ANIMAUX'],
  ),
  Chalet(
    nom: 'Rive Nord',
    categorie: "Bord de l'eau",
    ville: 'Tadoussac',
    prix: 140,
    note: 4.9,
    nbAvis: 31,
    image: 'assets/images/rive_nord.jpg',
    description: 'Grand chalet moderne avec vue sur le fleuve.',
    equipements: ['SPA', 'FOYER', 'WI-FI', 'ANIMAUX'],
  ),
  Chalet(
    nom: 'Le Sapinière',
    categorie: 'Forêt',
    ville: 'Val-David',
    prix: 110,
    note: 4.7,
    nbAvis: 20,
    image: 'assets/images/sapiniere.jpg',
    description: 'Chalet en bois entouré de sapins, parfait en hiver.',
    equipements: ['FOYER', 'WI-FI'],
  ),
];

// Retourne les chalets marqués comme favoris
List<Chalet> getFavoris() {
  List<Chalet> favoris = [];
  for (Chalet chalet in listeChalets) {
    if (chalet.estFavori) {
      favoris.add(chalet);
    }
  }
  return favoris;
}

// Retourne les chalets qui correspondent à la destination, au prix max et aux équipements
List<Chalet> rechercherChalets(String destination, List<String> equipements, int prixMax) {
  List<Chalet> resultats = [];
  for (Chalet chalet in listeChalets) {
    bool correspond = true;

    if (destination.isNotEmpty &&
        !chalet.ville.toLowerCase().contains(destination.toLowerCase()) &&
        !chalet.nom.toLowerCase().contains(destination.toLowerCase())) {
      correspond = false;
    }

    if (chalet.prix > prixMax) {
      correspond = false;
    }

    for (String equipement in equipements) {
      if (!chalet.equipements.contains(equipement)) {
        correspond = false;
      }
    }

    if (correspond) {
      resultats.add(chalet);
    }
  }
  return resultats;
}