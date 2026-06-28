import 'package:fpdart/fpdart.dart';
import '../entities/note_entity.dart';
import '../failures/note_failure.dart';

// "abstract" signifie que c'est juste un modèle, une définition, pas une implémentation réelle.
abstract class NoteRepository {
  // Retourne SOIT une erreur, SOIT une liste de notes
  Future<Either<NoteFailure, List<NoteEntity>>> getAllNotes();

  // Retourne SOIT une erreur, SOIT une note à parir de son id
  Future<Either<NoteFailure, NoteEntity>> getNoteById(String id);

  // Unit est l'équivalent de "void" dans fpdart.
  // Cela signifie : Retourne SOIT une erreur, SOIT rien (succès de l'enregistrement)
  Future<Either<NoteFailure, Unit>> saveNote(NoteEntity note);

  // Retourne SOIT une erreur, SOIT rien (succès de la suppression)
  Future<Either<NoteFailure, Unit>> deleteNote(String id);
}
