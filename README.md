# streaming_mvc

# Application d'émissions de streaming (Flutter, MVC)

## Répartition des responsabilités

- **Modèle (`lib/models/`)** : `Emission`, `Diffusion` et `DiffusionService`
  (génération aléatoire des diffusions). Aucune dépendance à Flutter.
- **Vue (`lib/views/`)** : `HomePage`, `GrilleEmissions`, `CarteEmission`,
  `DetailPage`. Elles affichent les données reçues et remontent les actions
  (callback `onTap`). La navigation est faite par la vue.
- **Contrôleur (`lib/controllers/`)** : `EmissionController`
  (`ChangeNotifier`) : charge les émissions, fournit les diffusions,
  gère l'onglet actif et notifie la vue. Il ne contient ni widget ni Navigator.

## Schéma des échanges

```
            action (onTap)                 appelle
  VUE  ───────────────────────►  CONTRÔLEUR  ───────────►  MODÈLE
 (widgets)                       (ChangeNotifier)        (Emission, Diffusion,
   ▲                                  │                    DiffusionService)
   │        notifyListeners()         │      données
   └──────────────────────────────────┘◄─────────────────────┘
```

![Écran de principal](screenshots/principal.png)
![Écran de detail](screenshots/detail1.png)
![Écran de detail](screenshots/detail2.png)
![Écran de detail](screenshots/detail3.png)
![Écran de detail](screenshots/detail4.png)


## Exécuter l'application

1. `flutter pub get`
2. Placer les 6 images dans `assets/images/`
3. `flutter run`

## Tester

`flutter test`
