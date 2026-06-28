import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:offline_note/core/router/app_router.dart';
import 'package:path_provider/path_provider.dart';

import 'core/providers/dependencies_provider.dart';
import 'data/models/note_model.dart';

void main() async {
  // 1. Indispensable quand on exécute du code asynchrone AVANT le runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Trouver le dossier sécurisé du téléphone
  final dir = await getApplicationDocumentsDirectory();

  // 3. Ouvrir Isar avec notre Modèle généré à la Phase 3
  final isar = await Isar.open([NoteModelSchema], directory: dir.path);

  runApp(
    // ProviderScope est le toit de notre application : il stocke l'état de tous les providers
    ProviderScope(
      overrides: [
        // MAGIE : On remplace l'erreur "UnimplementedError" par notre vraie base de données
        isarProvider.overrideWithValue(isar),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. On récupère notre configuration GoRouter
    final router = ref.watch(appRouterProvider);

    // 2. On utilise le constructeur ".router"
    return MaterialApp.router(
      title: 'Offline Notes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // 3. On passe les commandes au GPS
      routerConfig: router,
    );
  }
}
