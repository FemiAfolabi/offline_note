# 🏛️ Architecture du Projet : Offline Notes

Ce projet suit les principes stricts de la **Clean Architecture** pour garantir la testabilité, la maintenabilité et l'indépendance des frameworks.

## 📦 Stack Technologique
- **Interface & Framework :** Flutter
- **Gestion d'État & DI :** Riverpod (`flutter_riverpod`, `riverpod_generator`)
- **Base de Données Locale :** Isar (Offline-first)
- **Routage :** GoRouter
- **Programmation Fonctionnelle :** fpdart (Gestion des erreurs via `Either`)
- **Modélisation & Immuabilité :** Freezed, Equatable

## 🗂️ Structure des Dossiers (lib/)
Le code est strictement divisé en 3 couches isolées :

1. `/domain` (Le Cœur) : Entités, Value Objects, et contrats (Interfaces/Repositories). **Règle absolue : Ne dépend d'aucun package externe lié à l'UI ou à la base de données.**
2. `/data` (L'Infrastructure) : Implémentation des Repositories, modèles Isar (DTOs), et communication avec le stockage local.
3. `/presentation` (L'Interface) : Widgets Flutter, Providers (Riverpod), et gestion du thème/langue.

## 🔄 Flux de Données (Data Flow)
UI (Presentation) -> Appelle un Provider (Riverpod) -> Appelle un Cas d'Utilisation (Domain) -> Appelle un Repository (Data) -> Retourne un résultat typé via `fpdart` (Either).