import 'package:flutter/foundation.dart';

import '../models/diffusion.dart';
import '../models/diffusion_service.dart';
import '../models/emission.dart';

/// Contrôleur : coordonne la vue et le modèle.
/// Aucun widget, aucun Navigator ici.
class EmissionController extends ChangeNotifier {
  final DiffusionService _diffusionService;

  EmissionController({DiffusionService? diffusionService})
    : _diffusionService = diffusionService ?? DiffusionService();

  // Liste privée des émissions.
  final List<Emission> _emissions = [];

  // Cache : les diffusions aléatoires sont générées UNE fois par émission,
  // sinon elles changeraient à chaque reconstruction de l'écran.
  final Map<int, List<Diffusion>> _diffusionsParEmission = {};

  int _ongletActif = 0;

  /// Onglet sélectionné dans la BottomNavigationBar.
  int get ongletActif => _ongletActif;

  /// Construit les données simulées (mock).
  void loadEmissions() {
    _emissions
      ..clear()
      ..addAll(const [
        Emission(
          id: 1,
          nom: 'Documentaires',
          chaine: 'Radio 4',
          imagePath: 'assets/images/documentaires.jpg',
        ),
        Emission(
          id: 2,
          nom: 'Tendances Mode',
          chaine: 'Radio 3',
          imagePath: 'assets/images/mode.jpg',
        ),
        Emission(
          id: 3,
          nom: 'Enquêtes Criminelles',
          chaine: 'Radio 2',
          imagePath: 'assets/images/enquetes.jpg',
        ),
        Emission(
          id: 4,
          nom: 'Match de Foot',
          chaine: 'Radio 5',
          imagePath: 'assets/images/foot.jpg',
        ),
        Emission(
          id: 5,
          nom: 'Streaming Météo',
          chaine: 'Radio 1',
          imagePath: 'assets/images/meteo.jpg',
        ),
        Emission(
          id: 6,
          nom: 'Que des news',
          chaine: 'Radio 4',
          imagePath: 'assets/images/news.jpg',
        ),
      ]);
    notifyListeners(); // la vue se redessine
  }

  /// Retourne la liste (non modifiable) des émissions.
  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  /// Appelée quand l'utilisateur choisit une émission.
  /// Elle ne navigue pas : elle retourne l'émission, la vue navigue.
  Emission onEmissionSelected(Emission emission) => emission;

  /// Diffusions d'une émission (générées par le modèle, mises en cache).
  List<Diffusion> getDiffusions(Emission emission) {
    return _diffusionsParEmission.putIfAbsent(
      emission.id,
      () => _diffusionService.genererDiffusions(),
    );
  }

  /// Changement d'onglet de la barre de navigation.
  void changerOnglet(int index) {
    if (index == _ongletActif) return;
    _ongletActif = index;
    notifyListeners();
  }
}
