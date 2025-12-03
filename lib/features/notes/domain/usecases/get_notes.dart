import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

class GetNotes {
  final NotesRepository repository;
  
  GetNotes(this.repository);


  Future<List<NoteEntity>> call () async {
    return await repository.getNotes();
  }

}