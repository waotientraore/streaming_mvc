/// Modèle : représente une diffusion d'une émission.
class Diffusion {
  final int numero;
  final DateTime date;
  final int dureeMinutes;

  const Diffusion({
    required this.numero,
    required this.date,
    required this.dureeMinutes,
  });

  /// Date lisible au format AAAA-MM-JJ (ex : 2023-09-28).
  String get dateFormatee {
    final mois = date.month.toString().padLeft(2, '0');
    final jour = date.day.toString().padLeft(2, '0');
    return '${date.year}-$mois-$jour';
  }

  /// Durée lisible (ex : 45 min).
  String get dureeFormatee => '$dureeMinutes min';
}
