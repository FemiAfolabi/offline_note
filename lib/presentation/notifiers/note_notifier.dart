import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/dependencies_provider.dart';
import '../../domain/entities/note_entity.dart';

// Fichier généré pour la plomberie Riverpod
part 'note_notifier.g.dart';

// Le Notifier gère une liste d'entités de notes de manière asynchrone
@riverpod
class NoteList extends _$NoteList {
  // 1. La méthode build() est le point de départ.
  // Elle est appelée automatiquement par Riverpod la première fois qu'on a besoin des notes.
  @override
  Future<List<NoteEntity>> build() async {
    // On récupère notre contrat (Repository) via l'injection de dépendance
    final repository = ref.watch(noteRepositoryProvider);

    // On demande toutes les notes (cela retourne un Either de fpdart)
    final result = await repository.getAllNotes();

    // La fonction fold() de fpdart nous oblige à gérer le cas d'erreur (gauche) et le succès (droite)
    return result.fold(
      (failure) => throw Exception(
        'Impossible de charger les notes',
      ), // Déclenche AsyncError
      (notes) => notes, // Déclenche AsyncData
    );
  }

  // 2. Méthode pour ajouter ou modifier une note (Upsert)
  Future<void> addOrUpdateNote(NoteEntity note) async {
    final repository = ref.read(noteRepositoryProvider);

    // On passe temporairement l'état en chargement
    state = const AsyncValue.loading();

    // On sauvegarde en base de données
    await repository.saveNote(note);

    // Astuce d'expert : Invalider le provider force Riverpod à relancer
    // la méthode build() ci-dessus. La liste se mettra à jour toute seule !
    ref.invalidateSelf();
  }

  // 3. Méthode pour supprimer
  Future<void> deleteNote(String id) async {
    final repository = ref.read(noteRepositoryProvider);
    state = const AsyncValue.loading();
    await repository.deleteNote(id);
    ref.invalidateSelf();
  }
}
