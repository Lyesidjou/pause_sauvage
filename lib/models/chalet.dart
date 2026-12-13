class Chalet {
  String nom;
  String categorie;
  String ville;
  int prix;
  double note;
  int nbAvis;
  String image;
  String description;
  List<String> equipements;
  bool estFavori;

  Chalet({
    required this.nom,
    required this.categorie,
    required this.ville,
    required this.prix,
    required this.note,
    required this.nbAvis,
    required this.image,
    required this.description,
    required this.equipements,
    this.estFavori = false,
  });
}