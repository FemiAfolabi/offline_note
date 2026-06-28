import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_failure.freezed.dart';

@freezed
class NoteFailure with _$NoteFailure {
  // Erreur si la base de données locale plante
  const factory NoteFailure.databaseError() = _DatabaseError;
  // Erreur si on essaie de lire une note qui n'existe plus
  const factory NoteFailure.notFound() = _NotFound;
}
