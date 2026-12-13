/// Modèle : représente une émission de streaming.
/// Aucune dépendance à Flutter (pas de widgets, pas de BuildContext).
class Emission {
  final int id;
  final String nom;
  final String chaine;
  final String imagePath;

  const Emission({
    required this.id,
    required this.nom,
    required this.chaine,
    required this.imagePath,
  });

  /// Étiquette unique utilisée pour l'animation Hero
  /// (liste -> détail). Règle métier : un tag par émission.
  String get tag => 'streaming-$id';

  /// Règle de validation : une émission doit avoir un nom et une chaîne.
  bool get estValide => nom.trim().isNotEmpty && chaine.trim().isNotEmpty;
}
