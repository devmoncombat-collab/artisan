# ArtisanConnect

Application mobile Flutter de mise en relation entre artisans qualifiés et clients.

## 📱 Description

ArtisanConnect est une plateforme moderne qui permet aux artisans de présenter leurs compétences et réalisations, et aux clients de rechercher des professionnels, demander des devis et suivre leurs prestations.

## 🛠️ Stack Technique

### Frontend Mobile
- **Flutter** (SDK ^3.11.5)
- **Dart**

### Architecture & State Management
- **flutter_bloc** (^9.1.1) - Gestion d'état
- **go_router** (^17.3.0) - Navigation et routage
- **equatable** - Comparaison d'objets

### Backend & Services
- **Firebase Authentication** (^6.5.1) - Authentification
- **Cloud Firestore** (^6.4.1) - Base de données NoSQL
- **Firebase Storage** (^13.4.1) - Stockage d'images
- **Google Sign-In** (^6.2.0) - Connexion Google

### Autres dépendances
- **image_picker** (^0.8.8+1) - Sélection d'images
- **connectivity_plus** (^7.1.1) - Vérification de connexion
- **internet_connection_checker_plus** (^2.7.2) - Vérification Internet
- **shared_preferences** (^2.3.4) - Stockage local
- **uuid** (^4.5.3) - Génération d'identifiants uniques

## 📂 Structure du Projet

```
lib/
├── main.dart                          # Point d'entrée de l'application
├── firebase_options.dart              # Configuration Firebase
│
├── core/                              # Couche Core (partagée)
│   ├── constants/                     # Constantes de l'application
│   ├── router/                        # Configuration des routes
│   │   └── app_router.dart           # GoRouter configuration
│   ├── services/                      # Services utilitaires
│   │   └── prefs_service.dart        # SharedPreferences wrapper
│   └── theme/                         # Thème de l'application
│
├── features/                          # Fonctionnalités (Clean Architecture)
│   │
│   ├── auth/                          # Feature: Authentification
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── auth_user_model.dart    # Modèle utilisateur
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository_impl.dart # Implémentation du repository
│   │   │   └── services/
│   │   │       └── firebase_auth_service.dart # Service Firebase Auth
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── auth_user.dart          # Entité AuthUser
│   │   │   └── repositories/
│   │   │       └── auth_repository.dart    # Interface du repository
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── auth_bloc.dart         # BLoC principal
│   │       │   ├── auth_event.dart        # Événements
│   │       │   └── auth_state.dart        # États
│   │       ├── pages/
│   │       │   ├── splash_page.dart       # Écran de démarrage
│   │       │   ├── onboarding_page.dart   # Page d'onboarding
│   │       │   ├── login_with_google.dart # Connexion Google
│   │       │   └── no_internet_page.dart  # Page sans connexion
│   │       └── widgets/                   # Widgets réutilisables
│   │
│   ├── user/                          # Feature: Utilisateur
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── user_app_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── user_app_repository_impl.dart
│   │   │   └── services/
│   │   │       └── user_app_firebase_service.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_app.dart
│   │   │   └── repositories/
│   │   │       └── user_app_repository.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── user_app_bloc.dart
│   │       │   ├── user_app_event.dart
│   │       │   └── user_app_state.dart
│   │       ├── pages/
│   │       │   ├── profile.dart           # Profil utilisateur
│   │       │   └── edit_page.dart         # Modification profil
│   │       └── widgets/
│   │
│   ├── artisan/                       # Feature: Artisan (à créer)
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── artisan_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── artisan_repository_impl.dart
│   │   │   └── services/
│   │   │       └── artisan_firebase_service.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── artisan.dart
│   │   │   └── repositories/
│   │   │       └── artisan_repository.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── artisan_bloc.dart
│   │       │   ├── artisan_event.dart
│   │       │   └── artisan_state.dart
│   │       ├── pages/
│   │       │   ├── artisan_registration_page.dart  # Formulaire "Devenir artisan"
│   │       │   ├── artisan_home_page.dart          # Interface artisan
│   │       │   └── artisan_profile_page.dart       # Profil artisan public
│   │       └── widgets/
│   │
│   ├── post/                          # Feature: Posts/Feed
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── post_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── post_repository_impl.dart
│   │   │   └── services/
│   │   │       └── post_firebase_service.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── post.dart
│   │   │   └── repositories/
│   │   │       └── post_repository.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── post_bloc.dart
│   │       │   ├── post_event.dart
│   │       │   └── post_state.dart
│   │       ├── pages/
│   │       │   └── post_create_page.dart
│   │       └── widgets/
│   │           └── post_card.dart
│   │
│   └── message/                       # Feature: Messagerie
│       ├── data/
│       │   ├── models/
│       │   │   ├── message_model.dart
│       │   │   └── conversation_model.dart
│       │   ├── repositories/
│       │   │   └── message_repository_impl.dart
│       │   └── services/
│       │       └── message_firebase_service.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── message.dart
│       │   │   └── conversation.dart
│       │   └── repositories/
│       │       └── message_repository.dart
│       └── presentation/
│           ├── bloc/
│           │   ├── message_bloc.dart
│           │   ├── message_event.dart
│           │   └── message_state.dart
│           ├── pages/
│           │   ├── message_list_page.dart  # Liste des conversations
│           │   └── chat_page.dart          # Interface de chat
│           └── widgets/
│
└── pages/                             # Pages legacy (à migrer vers features)
    └── login_page.dart
```

## 🏗️ Architecture

### Clean Architecture + Feature-First

Le projet suit une architecture **Clean Architecture** avec une organisation **Feature-First** :

```
Feature/
├── domain/          # Logique métier (indépendante des frameworks)
│   ├── entities/    # Modèles de données purs
│   └── repositories/ # Interfaces des repositories
│
├── data/            # Implémentations concrètes
│   ├── models/      # Modèles avec sérialisation (JSON/Firestore)
│   ├── repositories/ # Implémentations des repositories
│   └── services/     # Services externes (Firebase, API)
│
└── presentation/    # Interface utilisateur
    ├── bloc/        # Gestion d'état (BLoC pattern)
    ├── pages/       # Écrans de l'application
    └── widgets/     # Widgets réutilisables
```

### Pattern BLoC (Business Logic Component)

```
Event → BLoC → State → UI
```

- **Event** : Action utilisateur (ex: `AuthSignInWithGoogleEvent`)
- **BLoC** : Logique métier (ex: `AuthBloc`)
- **State** : Éat de l'UI (ex: `AuthAuthenticatedState`)

### Navigation avec GoRouter

```dart
GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (...) => SplashPage()),
    GoRoute(path: '/login', builder: (...) => LoginWithGoogle()),
    GoRoute(path: '/home', builder: (...) => HomePage()),
    GoRoute(path: '/profile', builder: (...) => ProfilePage()),
    GoRoute(path: '/profile/:userId', builder: (...) => ProfilePage(userId: ...)),
    GoRoute(path: '/profile/edit', builder: (...) => EditProfilePage(user: ...)),
    GoRoute(path: '/create-post', builder: (...) => CreatePostPage()),
    GoRoute(path: '/messages', builder: (...) => MessageListPage()),
    GoRoute(path: '/messages/chat', builder: (...) => ChatPage(...)),
  ],
)
```

## 🎯 Fonctionnalités Principales

### 1. Authentification
- ✅ Connexion avec Google
- ✅ Inscription automatique lors de la première connexion
- ✅ Gestion des rôles (visitor, user, artisan)
- ✅ Déconnexion
- ✅ Vérification de connexion Internet

### 2. Gestion des Utilisateurs
- ✅ Consultation du profil
- ✅ Modification du profil
- ✅ Upload d'image de profil

### 3. Devenir Artisan (En cours)
- 🔄 Bouton "Devenir artisan" sur la page d'accueil
- 🔄 Formulaire d'inscription artisan
- 🔄 Attribution du rôle "artisan"
- 🔄 Interface dédiée aux artisans

### 4. Recherche d'Artisans (À venir)
- ⏳ Liste des artisans
- ⏳ Filtres par catégorie
- ⏳ Recherche par nom
- ⏳ Géolocalisation

### 5. Contacter un Artisan (Partiellement implémenté)
- ✅ Système de messagerie instantanée
- ✅ Liste des conversations
- ✅ Chat en temps réel
- ✅ Envoi de messages texte

### 6. Portfolio Artisan (À venir)
- ⏳ Publication de réalisations
- ⏳ Ajout de photos
- ⏳ Consultation publique

### 7. Gestion des Devis (À venir)
- ⏳ Demande de devis
- ⏳ Réponse artisan
- ⏳ Suivi de prestation

### 8. Paiements (À venir)
- ⏳ Intégration Mobile Money (Airtel Money, MTN)
- ⏳ Historique des transactions

## 🔄 Flux Utilisateur

### Flux Client
```
1. Connexion Google → SplashPage
2. Vérification onboarding → OnboardingPage (première fois)
3. Vérification auth → LoginWithGoogle (si non connecté)
4. HomePage (Feed + Profil)
5. Recherche d'artisans → Liste artisans
6. Consultation profil artisan → Détails
7. Contacter artisan → Chat
8. Demande de devis → Formulaire
```

### Flux Artisan
```
1. Connexion Google → SplashPage
2. HomePage avec bouton "Devenir artisan"
3. Clic sur "Devenir artisan" → Formulaire inscription
4. Soumission formulaire → Rôle mis à jour
5. Redirection vers interface artisan
6. Gestion profil professionnel
7. Publication de réalisations
8. Réponse aux demandes de devis
```

## 🗄️ Structure Firebase

### Collections Firestore

#### `users` - Utilisateurs
```javascript
{
  userId: string,
  email: string,
  name: string,
  imageUrl: string,
  role: "visitor" | "user" | "artisan",
  phone: string,
  createdAt: timestamp
}
```

#### `artisans` - Profils artisans
```javascript
{
  userId: string,
  profession: string,
  experience: string,
  availability: string,
  location: string,
  rating: number,
  description: string,
  createdAt: timestamp
}
```

#### `posts` - Publications
```javascript
{
  id: string,
  userId: string,
  content: string,
  images: string[],
  createdAt: timestamp
}
```

#### `conversations` - Conversations
```javascript
{
  id: string,
  participants: string[],
  lastMessage: string,
  lastMessageTime: timestamp,
  lastMessageSenderId: string,
  unreadCount: number
}
```

#### `messages` - Messages
```javascript
{
  id: string,
  conversationId: string,
  senderId: string,
  senderName: string,
  content: string,
  timestamp: timestamp,
  isRead: boolean
}
```

## 🚀 Installation et Configuration

### Prérequis
- Flutter SDK ^3.11.5
- Dart SDK
- Android Studio / Xcode
- Compte Firebase

### Étapes d'installation

1. **Cloner le projet**
```bash
git clone https://github.com/artisanconnect/artisanconnect.git
cd artisanconnect
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configuration Firebase**
   - Créer un projet sur [Firebase Console](https://console.firebase.google.com)
   - Ajouter les applications Android et iOS
   - Télécharger les fichiers de configuration :
     - `google-services.json` → `android/app/`
     - `GoogleService-Info.plist` → `ios/Runner/`
   - Activer Authentication (Google Sign-In)
   - Créer la base Firestore

4. **Configuration Google Sign-In**
   - Suivre les instructions dans `GOOGLE_AUTH_SETUP.md`

5. **Lancer l'application**
```bash
# Vérifier les devices connectés
flutter devices

# Lancer sur Android
flutter run

# Lancer sur iOS
flutter run -d ios
```

## 🧪 Tests

```bash
# Lancer les tests unitaires
flutter test

# Analyser le code
flutter analyze
```

## 📱 Écrans Principaux

1. **SplashPage** - Écran de démarrage avec vérification auth
2. **OnboardingPage** - Présentation de l'application (première fois)
3. **LoginWithGoogle** - Connexion avec Google
4. **HomePage** - Fil d'actualité + onglet profil
5. **ProfilePage** - Profil utilisateur
6. **EditProfilePage** - Modification du profil
7. **ArtisanRegistrationPage** - Formulaire "Devenir artisan"
8. **ArtisanHomePage** - Interface artisan
9. **MessageListPage** - Liste des conversations
10. **ChatPage** - Interface de chat
11. **CreatePostPage** - Création de publication
12. **NoInternetPage** - Page sans connexion

## 🎨 Design

### Couleurs
- **Bleu principal** : `#001F6B` (Confiance)
- **Orange** : `#F9A000` (Dynamisme)
- **Blanc** : `#FFFFFF` (Simplicité)

### Typographie
- **Poppins** - Police principale

## 👥 Équipe

- **Product Owner** : dclic
- **Scrum Master** : elfrid,laura
- **Développeurs Mobile Flutter** : elfrid,laura
- **QA & Tests** : elfrid ,laura

## 📅 Planification (Sprints)

| Sprint | Durée | Objectif |
|--------|-------|----------|
| Sprint 1 | 1 semaine | Authentification |
| Sprint 2 | 1 semaine | Gestion des artisans |
| Sprint 3 | 1 semaine | Portfolio |
| Sprint 4 | 1 semaine | Devis & Suivi |
| Sprint 5 | 1 semaine | Paiement & Chat |

## 🔮 Évolutions Futures

- Appels vidéo entre artisans et clients
- Réservation en ligne
- Version Web
- Abonnement Premium
- Intelligence Artificielle de recommandation
- Traduction multilingue
- Tableau de bord administrateur avancé

## 📄 Licence

Ce projet est développé dans le cadre du projet ArtisanConnect.

## 📞 Contact

Pour toute question ou suggestion, n'hésitez pas à contacter l'équipe de développement.

---

**Développé avec ❤️ par l'équipe ArtisanConnect**#   a r t i s a n  
 #   a r t i s a n  
 