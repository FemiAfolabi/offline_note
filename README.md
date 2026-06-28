# Offline-First Notes App

Une application de prise de notes robuste, pensée pour fonctionner 100% hors-ligne. 
Ce projet est une démonstration d'ingénierie logicielle mobile appliquant les principes de la **Clean Architecture**.

## Stack Technique

* **Framework :** Flutter
* **Base de données (Local) :** [Isar Database](https://isar.dev/) (NoSQL, ultra-rapide)
* **Gestion d'état & DI :** [Riverpod](https://riverpod.dev/) (Injection de dépendances sécurisée à la compilation)
* **Navigation :** [GoRouter](https://pub.dev/packages/go_router) (Routage déclaratif)
* **Programmation Fonctionnelle :** [fpdart](https://pub.dev/packages/fpdart) (Gestion explicite des erreurs via `Either`)

## Architecture (Domain-Driven)

L'application est découpée en couches strictes pour garantir une séparation des responsabilités :
1. **Domain (Le Cerveau) :** Entités (`NoteEntity` avec UUID), Contrats (`NoteRepository`), et gestion des erreurs (`NoteFailure`). Totalement indépendant de tout package externe lourd.
2. **Data (Le Sous-sol) :** Modèles spécifiques à la base de données (`NoteModel`) et implémentation du contrat Isar (`NoteRepositoryImpl`).
3. **Presentation (L'Interface) :** `ConsumerWidgets` écoutant l'état asynchrone (`AsyncValue`) fourni par les Notifiers Riverpod.

## Installation & Lancement

1. Clonez ce dépôt.
2. Installez les dépendances :
   ```bash
   flutter pub get
3. Générez les fichiers techniques (Isar & Riverpod) :
    ```bash
    dart run build_runner build -d
4. Lancez l'application :
    ```bash
    flutter run

## Dépannage (Troubleshooting)

    Erreur Gradle avec Isar (Android) : 
    Si la compilation échoue avec des erreurs liées au SDK 34/35 ou au namespace, vérifiez le script défensif injecté dans android/build.gradle.kts.