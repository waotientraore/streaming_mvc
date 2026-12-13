import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import 'detail_page.dart';
import 'grille_emissions.dart';

/// Vue : page d'accueil. Utilise le contrôleur pour obtenir les émissions.
class HomePage extends StatelessWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder redessine la vue à chaque notifyListeners()
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.amber,
            leading: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {},
            ),
            title: const Text(
              'Vos émissions en streaming',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            actions: [
              IconButton(icon: const Icon(Icons.list), onPressed: () {}),
            ],
          ),
          body: GrilleEmissions(
            emissions: controller.getEmissions(),
            onTap: (emission) {
              // 1) La vue remonte l'action au contrôleur
              final choisie = controller.onEmissionSelected(emission);
              // 2) La NAVIGATION reste la responsabilité de la vue
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(
                    emission: choisie,
                    diffusions: controller.getDiffusions(choisie),
                  ),
                ),
              );
            },
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.ongletActif,
            onTap: controller.changerOnglet,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Recherche',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        );
      },
    );
  }
}
