import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Le contrôleur est créé ici, une seule fois (et non dans build()).
  final controller = EmissionController()..loadEmissions();

  runApp(MonApplication(controller: controller));
}

class MonApplication extends StatelessWidget {
  final EmissionController controller;

  const MonApplication({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Émissions en streaming (MVC)',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: HomePage(controller: controller),
    );
  }
}
