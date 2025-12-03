import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

class UpdateNoteUseCase {
  final NotesRepository repository;

  UpdateNoteUseCase({required this.repository});

  Future<void> call(NoteEntity note) async {
    return await repository.updateNote(note);
  }
}
 

