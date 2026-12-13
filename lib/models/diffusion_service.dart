import 'dart:math';

import 'diffusion.dart';

/// Service du modèle : génère des diffusions aléatoires.
/// La logique de génération est ici, pas dans le widget.
class DiffusionService {
  final Random _random;

  /// On peut injecter un Random (utile pour les tests).
  DiffusionService({Random? random}) : _random = random ?? Random();

  List<Diffusion> genererDiffusions({int nombre = 5}) {
    // Numéros de diffusion mélangés (comme sur les captures de l'énoncé).
    final numeros = List<int>.generate(nombre, (i) => i + 1)..shuffle(_random);

    return numeros
        .map(
          (n) => Diffusion(
            numero: n,
            date: _dateAleatoire(),
            dureeMinutes: 20 + _random.nextInt(61), // 20 à 80 min
          ),
        )
        .toList();
  }

  /// Date aléatoire entre le 1er janvier et fin septembre 2023.
  DateTime _dateAleatoire() {
    final debut = DateTime(2023, 1, 1);
    return debut.add(Duration(days: _random.nextInt(273)));
  }
}
