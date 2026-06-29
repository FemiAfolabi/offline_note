import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../notifiers/note_notifier.dart';

// 1. Notre écran étend ConsumerWidget
class NotesScreen extends ConsumerWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2. On ÉCOUTE (watch) le provider.
    // Dès que la liste change dans le Cerveau, cette ligne redessine l'écran.
    final notesAsync = ref.watch(filteredNotesProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(
            hintText: 'Rechercher une note...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white60),
          ),
          style: const TextStyle(color: Colors.white, fontSize: 18),
          onChanged: (value) {
            // Ta ligne de commande exacte !
            ref.read(searchQueryProvider.notifier).updateSearch(value);
          },
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      // 3. La magie du .when() de Riverpod
      body: notesAsync.when(
        // État 1 : Les données sont là (Succès)
        data: (notes) {
          if (notes.isEmpty) {
            return const Center(child: Text('Aucune note pour le moment.'));
          }
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return InkWell(
                child: ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.description),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Action ponctuelle : on utilise read() et on appelle deleteNote
                      ref.read(noteListProvider.notifier).deleteNote(note.id);
                    },
                  ),
                ),
                onTap: () {
                  context.push('/edit/${note.id}');
                },
              );
            },
          );
        },
        // État 2 : Chargement en cours
        loading: () => const Center(child: CircularProgressIndicator()),
        // État 3 : Une erreur s'est produite
        error: (error, stackTrace) => Center(
          child: Text(
            'Erreur: $error',
            style: const TextStyle(color: Colors.red),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/edit/new');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
