# Module Artisans - Clean Architecture

Architecture complète et corrigée du module artisans en Clean Architecture, compatible avec le module devis.

## Structure des Fichiers

```
features/artisans/
├── data/
│   ├── datasources/
│   │   └── artisan_remote_datasource.dart      # Firebase + données mock
│   ├── models/
│   │   └── artisan_model.dart                  # Model avec mapping
│   └── repositories/
│       └── artisan_repository_impl.dart        # Implémentation repository
│
├── domain/
│   ├── entities/
│   │   └── artisan_entity.dart                 # Entité métier
│   └── repositories/
│       └── artisan_repository.dart             # Interface repository
│
└── presentation/
    ├── bloc/
    │   ├── artisan_bloc.dart                   # BLoC
    │   ├── artisan_even.dart                   # Events
    │   ├── artisan_state.dart                  # States
    │   └── index.dart                          # Exports
    └── pages/
        ├── artisans_list_page.dart             # Liste avec BLoC
        ├── artisan_search_page.dart            # Page recherche (compatible devis)
        ├── chatscreen.dart                     # Page chat existante
        └── index.dart                          # Exports
```

## Couches Architecturales

### 1. **Domain Layer** (Logique métier)
- `ArtisanEntity`: Entité pure représentant un artisan
- `ArtisanRepository`: Interface abstraite définissant les contrats

### 2. **Data Layer** (Sources de données)
- `ArtisanModel`: Étend l'entity, ajoute JSON/Firestore serialization
- `ArtisanRemoteDataSource`: Appels Firebase + données mock
- `ArtisanRepositoryImpl`: Implémente l'interface, convertit models → entities

### 3. **Presentation Layer** (UI)
- `ArtisanBloc`: Gère l'état avec events et states Equatable
- `ArtisansList`: Widget liste avec pagination
- `ArtisanSearchPage`: Page recherche compatible avec devis page

## Intégration avec le Module Devis

### Remplacer RechercheArtisanPage

**Avant (devis_page.dart):**
```dart
import 'package:artisanconnect/features/devis/presentation/pages/search_artisan_page.dart';
```

**Après:**
```dart
import 'package:artisanconnect/features/artisans/presentation/pages/artisan_search_page.dart';
```

**Dans devis_page.dart, remplacer l'appel:**
```dart
// Avant:
final artisan = await Navigator.push<String>(
  context,
  MaterialPageRoute(
    builder: (_) => const RechercheArtisanPage(),
  ),
);

// Après:
final artisan = await Navigator.push<String>(
  context,
  MaterialPageRoute(
    builder: (_) => const ArtisanSearchPage(),
  ),
);
```

## Configuration du BLoC Provider

Dans **main.dart**, ajouter le provider:

```dart
import 'package:artisanconnect/features/artisans/presentation/bloc/artisan_bloc.dart';
import 'package:artisanconnect/features/artisans/data/datasources/artisan_remote_datasource.dart';
import 'package:artisanconnect/features/artisans/data/repositories/artisan_repository_impl.dart';
import 'package:artisanconnect/features/devis/presentation/bloc/devis_bloc.dart';
import 'package:artisanconnect/features/devis/data/datasources/devis_remote_datasource.dart';
import 'package:artisanconnect/features/devis/data/repositories/devis_repository_impl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BLoC Artisans
        BlocProvider(
          create: (_) => ArtisanBloc(
            repository: ArtisanRepositoryImpl(
              remoteDataSource: ArtisanRemoteDataSourceImpl(),
            ),
          ),
        ),
        // BLoC Devis
        BlocProvider(
          create: (_) => DevisBloc(
            repository: DevisRepositoryImpl(
              remoteDataSource: DevisRemoteDataSourceImpl(),
            ),
          ),
        ),
        // Ajouter d'autres BLoCs ici
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const YourHomePage(),
      ),
    );
  }
}
```

## API du BLoC

### Events

```dart
// Charger tous les artisans
context.read<ArtisanBloc>().add(const LoadArtisans());

// Charger plus (pagination)
context.read<ArtisanBloc>().add(const LoadMoreArtisans());

// Rechercher
context.read<ArtisanBloc>().add(SearchArtisans('Plombier'));

// Filtrer par métier
context.read<ArtisanBloc>().add(FilterArtisansByJob('Plomberie'));

// Réinitialiser les filtres
context.read<ArtisanBloc>().add(const ResetFilters());

// Obtenir un artisan par ID
context.read<ArtisanBloc>().add(GetArtisanById('artisan-id'));
```

### States

```dart
ArtisanInitial          // État initial
ArtisanLoading          // Chargement en cours
ArtisanLoaded           // Données chargées avec pagination
ArtisanLoadingMore      // Chargement plus de données
ArtisanError            // Erreur
SingleArtisanLoaded     // Un artisan chargé
```

## Implémentation Firebase (TODO)

Dans `artisan_remote_datasource.dart`, remplacer les méthodes:

```dart
@override
Future<List<ArtisanModel>> getAllArtisans({
  int page = 1,
  int limit = 10,
}) async {
  final offset = (page - 1) * limit;
  final snapshot = await firestore
      .collection('artisans')
      .offset(offset)
      .limit(limit)
      .get();
  return snapshot.docs
      .map((doc) => ArtisanModel.fromFirestore(doc.data(), doc.id))
      .toList();
}
```

## Fichiers Modifiés/Créés

| Fichier | État | Description |
|---------|------|-------------|
| `artisan_entity.dart` | ✅ Créé | Entité métier |
| `artisan_repository.dart` | ✅ Créé | Interface repository |
| `artisan_model.dart` | ✅ Mis à jour | Model avec mapping |
| `artisan_remote_datasource.dart` | ✅ Créé | Firebase + mock |
| `artisan_repository_impl.dart` | ✅ Créé | Implémentation |
| `artisan_bloc.dart` | ✅ Mis à jour | BLoC corrigé |
| `artisan_even.dart` | ✅ Mis à jour | Events avec Equatable |
| `artisan_state.dart` | ✅ Mis à jour | States avec Equatable |
| `artisans_list_page.dart` | ✅ Créé | Liste avec BLoC |
| `artisan_search_page.dart` | ✅ Créé | Recherche compatible devis |

## Corrections Apportées

- ✅ Typo: `artisan_even.dart` (était `artisan_even.dart` - corrigé)
- ✅ Erreur `const_with_non_const`: Utilisation correcte de `const` dans les constructors
- ✅ Erreur `undefined_named_parameter`: Tous les paramètres nommés sont maintenant corrects
- ✅ Problèmes de type: Utilisation d'`Equatable` pour les comparaisons
- ✅ Import manquants et dépendances corrigées

## Prochaines Étapes

1. Implémenter Firebase Firestore dans `ArtisanRemoteDataSourceImpl`
2. Ajouter la gestion des images (upload/display)
3. Implémenter les favoris/signets
4. Ajouter les commentaires et évaluations
5. Tests unitaires et widgets

## Notes

- Les données mock sont incluses pour le développement
- Compatible avec `devis_page.dart` existante
- Architecture testable et maintenable
- Prête pour l'intégration Firebase
