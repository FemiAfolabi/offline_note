import 'package:fpdart/fpdart.dart';
import 'package:isar/isar.dart';

import '../../domain/entities/note_entity.dart';
import '../../domain/failures/note_failure.dart';
import '../../domain/repositories/note_repository.dart';
import '../models/note_model.dart';

// Le mot-clé "implements" force cette classe à respecter le contrat du Cerveau
class NoteRepositoryImpl implements NoteRepository {
  // On demande la base de données Isar prête à l'emploi
  final Isar isar;

  NoteRepositoryImpl(this.isar);

  @override
  Future<Either<NoteFailure, List<NoteEntity>>> getAllNotes() async {
    try {
      // 1. On interroge Isar pour récupérer tous les modèles
      final models = await isar.noteModels.where().findAll();

      // 2. Ta fameuse ligne de code : on convertit en Entités
      final entities = models.map((model) => model.toEntity()).toList();

      // 3. On retourne le succès (Right)
      return right(entities);
    } catch (e) {
      // Si Isar plante, on retourne proprement notre erreur métier (Left)
      return left(const NoteFailure.databaseError());
    }
  }

  @override
  Future<Either<NoteFailure, NoteEntity>> getNoteById(String id) async {
    try {
      // Isar a généré "idEqualTo" car on avait mis un @Index sur l'UUID !
      final model = await isar.noteModels.where().idEqualTo(id).findFirst();

      if (model != null) {
        return right(model.toEntity());
      } else {
        return left(const NoteFailure.notFound());
      }
    } catch (e) {
      return left(const NoteFailure.databaseError());
    }
  }

  @override
  Future<Either<NoteFailure, Unit>> saveNote(NoteEntity note) async {
    try {
      // 1. On convertit l'Entité en Modèle avant de l'envoyer au sous-sol
      final model = NoteModel.fromEntity(note);

      // 2. On ouvre un sas de sécurité pour l'écriture (writeTxn)
      await isar.writeTxn(() async {
        // put() fait un "Upsert" : il crée ou remplace grâce à l'ID
        await isar.noteModels.put(model);
      });

      // Unit est la façon fpdart de dire "Succès, mais je n'ai rien de spécial à te renvoyer"
      return right(unit);
    } catch (e) {
      return left(const NoteFailure.databaseError());
    }
  }

  @override
  Future<Either<NoteFailure, Unit>> deleteNote(String id) async {
    try {
      await isar.writeTxn(() async {
        // On supprime en utilisant notre index (l'UUID)
        await isar.noteModels.where().idEqualTo(id).deleteAll();
      });
      return right(unit);
    } catch (e) {
      return left(const NoteFailure.databaseError());
    }
  }
}
