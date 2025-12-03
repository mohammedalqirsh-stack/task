import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/note_model.dart';

/// ✨ هذا هو الـ DataSource المسؤول عن التخزين المحلي
abstract class NotesLocalDataSource {
  /// جلب الملاحظات من الجهاز
  Future<List<NoteModel>> getNotes();

  /// حفظ الملاحظات في الجهاز
  Future<void> saveNotes(List<NoteModel> notes);
}

/// ✨ هنا نكتب التطبيق الحقيقي للواجهة فوق
class NotesLocalDataSourceImpl implements NotesLocalDataSource {
  final SharedPreferences prefs;

  /// نمرر SharedPreferences من الخارج (Dependency Injection)
  NotesLocalDataSourceImpl(this.prefs);

  /// المفتاح الذي سنخزن فيه البيانات داخل الجهاز
  final String key = "NOTES_STORAGE";

  @override
  Future<List<NoteModel>> getNotes() async {
    /// نقرأ النص المخزن داخل SharedPreferences
    final data = prefs.getString(key);

    /// إذا لم نجد بيانات نرجع قائمة فاضية
    if (data == null) return [];

    /// data هنا عبارة عن نص JSON → نحوله إلى List
    final List decoded = json.decode(data);

    /// نحول كل عنصر في القائمة إلى NoteModel
    return decoded.map((e) => NoteModel.fromJson(e)).toList();
  }

  @override
  Future<void> saveNotes(List<NoteModel> notes) async {
    /// notes قائمة ملاحظات → نحولها إلى JSON
    final encoded =
        json.encode(notes.map((e) => e.toJson()).toList());

    /// نخزن JSON كنص داخل SharedPreferences
    await prefs.setString(key, encoded);
  }
}