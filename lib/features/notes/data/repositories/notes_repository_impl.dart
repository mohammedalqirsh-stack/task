import 'package:flutter_exercise/features/notes/data/datasources/notes_local_data_source.dart';
import 'package:flutter_exercise/features/notes/data/models/note_model.dart';
import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesLocalDataSource localDataSource;

  NotesRepositoryImpl({required this.localDataSource});

  @override
  Future<List<NoteEntity>> getNotes() async {
    // نجلب الملاحظات من الـ Local Data Source
    final models = await localDataSource.getNotes();

    // نحول NoteModel → NoteEntity
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addNote(NoteEntity note) async {
    final models = await localDataSource.getNotes();

    // نضيف الملاحظة الجديدة بعد تحويلها إلى Model
    models.add(NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      data: note.data,
    ));

    await localDataSource.saveNotes(models);
  }

  @override
  Future<void> updateNote(NoteEntity updatedNote) async {
    final models = await localDataSource.getNotes();

    final index = models.indexWhere((m) => m.id == updatedNote.id);
    if (index != -1) {
      models[index] = NoteModel(
        id: updatedNote.id,
        title: updatedNote.title,
        content: updatedNote.content,
        data: updatedNote.data,
      );
    }

    await localDataSource.saveNotes(models);
  }

  @override
  Future<void> deleteNote(int id) async {
    final models = await localDataSource.getNotes();

    models.removeWhere((note) => note.id == id);

    await localDataSource.saveNotes(models);
  }
}