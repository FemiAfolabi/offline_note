import 'package:isar/isar.dart';
import '../../domain/entities/note_entity.dart';

// Fichier généré par isar_generator
part 'note_model.g.dart';

@collection // Indique à Isar que cette classe est une table de base de données
class NoteModel {
  // L'ID technique obligatoire pour Isar (int)
  Id isarId = Isar.autoIncrement;

  // L'ID métier (UUID) venu de notre Domain.
  // @Index(unique: true, replace: true) permet de faire des recherches ultra-rapides
  // sur ce champ et de remplacer la note si l'UUID existe déjà (Upsert).
  @Index(unique: true, replace: true)
  late String id;

  late String title;
  late String content;
  late String category;
  late DateTime createdAt;
  late DateTime updatedAt;

  // --- MAPPERS (Convertisseurs) ---

  // 1. Convertit une Entité (Domain) en Modèle (Data) pour sauvegarder en base
  static NoteModel fromEntity(NoteEntity entity) {
    return NoteModel()
      ..id = entity.id
      ..title = entity.title
      ..content = entity.content
      ..category = entity.category
      ..createdAt = entity.createdAt
      ..updatedAt = entity.updatedAt;
  }

  // 2. Convertit le Modèle (Data) en Entité (Domain) pour l'envoyer au Cerveau
  NoteEntity toEntity() {
    return NoteEntity(
      id: id,
      title: title,
      content: content,
      category: category,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
