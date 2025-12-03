import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

class AddNote {
  final NotesRepository repository;

  AddNote(this.repository);

  Future<void> call(NoteEntity note) async {
    return await repository.addNote(note);
  }
}
 