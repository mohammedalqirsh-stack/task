import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

class DeleteNoteUseCase {
  final NotesRepository repository;

  DeleteNoteUseCase({required this.repository});

  Future<void> call(String id) async {
    return await repository.deleteNote(id as int);
  }
}
