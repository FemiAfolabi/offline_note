import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart'; //Ajouter ça à la dépendance
import '../../domain/entities/note_entity.dart';
import '../notifiers/note_notifier.dart';

class EditNoteScreen extends ConsumerStatefulWidget {
  final String noteId;
  const EditNoteScreen({super.key, required this.noteId});

  @override
  ConsumerState<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends ConsumerState<EditNoteScreen> {
  // 1. La clé globale qui permet de contrôler le widget Form à distance
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 2. Si on est en mode édition, on pré-remplit les champs avec la note existante
    if (!_isInitialized && widget.noteId != 'new') {
      ref.read(noteListProvider).whenData((notes) {
        final note = notes.firstWhere((n) => n.id == widget.noteId);
        _titleController.text = note.title;
        _contentController.text = note.content;
      });
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    // 3. Toujours libérer la mémoire des contrôleurs
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveForm() {
    // 4. On demande au Form de valider tous ses sous-champs
    if (_formKey.currentState!.validate()) {
      final isNew = widget.noteId == 'new';

      final note = NoteEntity(
        id: isNew ? const Uuid().v4() : widget.noteId,
        title: _titleController.text,
        content: _contentController.text,
        category: 'Général',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // 5. Envoi au Notifier Riverpod
      ref.read(noteListProvider.notifier).addOrUpdateNote(note);

      // Retour à l'écran précédent
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.noteId == 'new' ? 'Nouvelle Note' : 'Modifier la Note',
        ),
      ),
      body: Form(
        key: _formKey, // Liaison de la clé
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Titre de la note'),
              // Règle de validation
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Le titre ne peut pas être vide';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _contentController,
              decoration: const InputDecoration(labelText: 'Contenu'),
              maxLines: 20,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Le contenu ne peut pas être vide';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveForm,
              child: const Text('Sauvegarder'),
            ),
          ],
        ),
      ),
    );
  }
}
