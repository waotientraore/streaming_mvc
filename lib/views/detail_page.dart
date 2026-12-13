import 'package:flutter/material.dart';

import '../models/diffusion.dart';
import '../models/emission.dart';

/// Vue : page de détail. Reçoit l'émission ET ses diffusions déjà prêtes.
/// Aucune génération aléatoire ici.
class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // l'image passe derrière la barre
      appBar: AppBar(
        backgroundColor: Colors.black26,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      body: Column(
        children: [
          // Image avec animation Hero (même tag que la carte)
          Hero(
            tag: emission.tag,
            child: Image.asset(
              emission.imagePath,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(height: 300, color: Colors.grey.shade300),
            ),
          ),
          // Bandeau violet : nom + chaîne
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emission.nom,
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
                Text(
                  emission.chaine,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          // Liste des diffusions
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: diffusions.length,
              itemBuilder: (context, index) {
                final d = diffusions[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Diffusion ${d.numero} - '),
                      const Icon(Icons.volume_up),
                      Text(' Date: ${d.dateFormatee}  (${d.dureeFormatee})'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
