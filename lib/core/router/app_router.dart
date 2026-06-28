import 'package:go_router/go_router.dart';
import 'package:offline_note/presentation/screens/edit_note_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../presentation/screens/notes_screen.dart';

// Génération de code Riverpod
part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      // Route 1 : L'écran d'accueil (Liste des notes)
      GoRoute(path: '/', builder: (context, state) => const NotesScreen()),
      // Route 2 : L'écran d'édition / création
      GoRoute(
        path: '/edit/:id',
        builder: (context, state) {
          final noteId = state.pathParameters['id'] ?? 'new';
          return EditNoteScreen(noteId: noteId);
        },
      ),
    ],
  );
}
