# TP1 - Flutter Mobile Application

Une application Flutter complète de gestion de librairie avec panier d'achat.

## Fonctionnalités

### 1. Authentification et Utilisateurs
- Formulaire d'inscription (SignUp) avec validation
- Gestion des utilisateurs avec SharedPreferences
- Validation des champs (email, mot de passe, etc.)

### 2. Navigation
- Routes nommées et routes normales
- BottomNavigationBar pour navigation entre écrans
- TabBar pour navigation par onglets
- Drawer pour basculer entre différents modes de navigation

### 3. Gestion des Livres
- Affichage des livres (HomeScreen, LibraryScreen)
- Détails des livres (DetailsScreen)
- Panier d'achat (BasketScreen)
- Base de données SQLite pour stocker les livres du panier

### 4. Base de Données
- SQLite avec SQFlite
- CRUD complet pour les livres
- Relation User-Book (0,1-*)
- Stockage local avec SharedPreferences

### 5. Interface Utilisateur
- Layout responsive (multi-pane pour tablettes/desktop)
- Thème clair/sombre
- Widgets personnalisés réutilisables
- Design Material Design

## Structure du Projet

```
lib/
├── main.dart
├── models/
│   ├── book.dart
│   └── user.dart
├── Screens/
│   ├── SignUpScreen/
│   ├── HomeScreen/
│   ├── LibraryScreen/
│   ├── DetailsScreen/
│   ├── BasketScreen/
│   ├── MainScreen/
│   ├── ResponsiveScreen/
│   └── TestSharedPrefScreen/
├── services/
│   ├── database_helper.dart
│   ├── book_service.dart
│   └── user_service.dart
└── widgets/
    ├── home_cell.dart
    ├── library_cell.dart
    ├── custom_input_decoration.dart
    ├── bottom_nav_bar.dart
    ├── my_tab_bar.dart
    └── custom_drawer.dart
```

## Technologies Utilisées

- **Flutter** - Framework de développement
- **Dart** - Langage de programmation
- **SQFlite** - Base de données SQLite
- **SharedPreferences** - Stockage local de données simples
- **Material Design** - Design system

## Installation

1. Clonez le dépôt :
```bash
git clone <url-du-depot>
cd tp1
```

2. Installez les dépendances :
```bash
flutter pub get
```

3. Lancez l'application :
```bash
flutter run
```

## Dépendances

- `shared_preferences: ^2.5.3` - Stockage local
- `sqflite: ^2.4.2` - Base de données SQLite
- `path: ^1.9.1` - Manipulation des chemins

## Auteur

Projet développé dans le cadre du TP Mobile Flutter.
