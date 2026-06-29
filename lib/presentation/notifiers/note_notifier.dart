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

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => ''; // Par défaut, la recherche est vide

  void updateSearch(String newQuery) {
    state = newQuery;
  }
}

@riverpod
AsyncValue<List<NoteEntity>> filteredNotes(FilteredNotesRef ref) {
  // 1. On observe la liste originale des notes (issue de la base de données)
  final notesAsync = ref.watch(noteListProvider);

  // 2. On observe ce que l'utilisateur tape (converti en minuscules pour la recherche)
  final searchQuery = ref.watch(searchQueryProvider).toLowerCase();

  // 3. On retourne la nouvelle liste dérivée grâce à la méthode 'whenData' de AsyncValue
  return notesAsync.whenData((notes) {
    if (searchQuery.trim().isEmpty) {
      return notes; // Si la recherche est vide, on renvoie la liste complète
    }

    // C'est ici qu'intervient ta méthode where !
    return notes.where((note) {
      final titleMatch = note.title.toLowerCase().contains(searchQuery);
      final contentMatch = note.content.toLowerCase().contains(searchQuery);

      // On conserve la note si le texte est trouvé dans le titre OU le contenu
      return titleMatch || contentMatch;
    }).toList();
  });
}
