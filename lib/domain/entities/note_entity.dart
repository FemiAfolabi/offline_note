import 'package:freezed_annotation/freezed_annotation.dart';

// Cette ligne indique à Freezed qu'il va devoir générer un fichier partenaire
part 'note_entity.freezed.dart';

@freezed
class NoteEntity with _$NoteEntity {
  // Le constructeur de notre Entité. Tout est 'required' (obligatoire)
  const factory NoteEntity({
    required String id,
    required String title,
    required String content,
    required String category,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _NoteEntity;

  // Cette ligne technique est obligatoire avec Freezed si on veut ajouter
  // nos propres fonctions (comme notre fameuse description) à l'intérieur de la classe.
  const NoteEntity._();

  // Le getter qui génère la description à la volée !
  // Pas besoin de la stocker en base de données.
  String get description {
    if (content.length <= 50) return content;
    return '${content.substring(0, 50)}...';
  }
}
