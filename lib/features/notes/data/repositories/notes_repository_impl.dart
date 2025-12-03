import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:flutter_exercise/features/notes/domain/repositories/notes_repository.dart';

// هذا سيكون مكان تخزين مؤقت لتدريبك فقط
// لاحقاً يمكنك تغييره إلى قاعدة بيانات حقيقية
List<NoteEntity> _notesStorage = [];

class NotesRepositoryImpl implements NotesRepository {
  @override
  Future<List<NoteEntity>> getNotes() async {
    // يرجع كل الملاحظات من التخزين
    return _notesStorage;
  }

  @override
  Future<void> addNote(NoteEntity note) async {
    // إضافة نوت جديدة
    _notesStorage.add(note);
  }

  @override
  Future<void> updateNote(NoteEntity updatedNote) async {
    // نبحث عن النوت التي نريد تعديلها
    final index = _notesStorage.indexWhere((n) => n.id == updatedNote.id);

    if (index != -1) {
      _notesStorage[index] = updatedNote; // تعديل النوت
    }
  }

  @override
  Future<void> deleteNote(id) async {
    // حذف النوت حسب الـ id
    _notesStorage.removeWhere((note) => note.id == id);
  }
}