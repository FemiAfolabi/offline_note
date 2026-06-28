import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:isar/isar.dart';

import '../../data/repositories/note_repository_impl.dart';
import '../../domain/repositories/note_repository.dart';

part 'dependencies_provider.g.dart';

// 1. Le "Câble" de notre base de données Isar
@Riverpod(keepAlive: true)
Isar isar(IsarRef ref) {
  // Astuce de pro : On lance une erreur par défaut.
  // L'initialisation d'Isar prend du temps (asynchrone), on ne peut pas le faire ici.
  // Nous allons écraser cette erreur par la VRAIE base de données au lancement de l'application.
  throw UnimplementedError('Isar doit être initialisé dans le main.dart');
}

// 2. Le "Câble" de notre Repository
@Riverpod(keepAlive: true)
NoteRepository noteRepository(NoteRepositoryRef ref) {
  // On récupère l'instance d'Isar via le provider ci-dessus
  final isarInstance = ref.watch(isarProvider);

  // On injecte Isar dans l'implémentation, et le tour est joué !
  return NoteRepositoryImpl(isarInstance);
}
