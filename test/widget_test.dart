import 'package:flutter_test/flutter_test.dart';
import 'package:streaming_mvc/controllers/emission_controller.dart';

void main() {
  test('loadEmissions charge 6 émissions valides', () {
    final c = EmissionController()..loadEmissions();
    expect(c.getEmissions().length, 6);
    expect(c.getEmissions().every((e) => e.estValide), true);
  });

  test('onEmissionSelected retourne l\'émission choisie', () {
    final c = EmissionController()..loadEmissions();
    final premiere = c.getEmissions().first;
    expect(c.onEmissionSelected(premiere), premiere);
  });

  test('les diffusions sont stables pour une même émission', () {
    final c = EmissionController()..loadEmissions();
    final e = c.getEmissions().first;
    expect(identical(c.getDiffusions(e), c.getDiffusions(e)), true);
    expect(c.getDiffusions(e).length, 5);
  });

  test('changerOnglet notifie les écouteurs', () {
    final c = EmissionController();
    var appels = 0;
    c.addListener(() => appels++);
    c.changerOnglet(2);
    expect(c.ongletActif, 2);
    expect(appels, 1);
  });
}
