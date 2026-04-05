import '../../domain/entities/note_entity.dart';

class NoteModel extends NoteEntity {
  NoteModel({
    required int id,
    required String title,
    required String content,
    required String data,
  }) : super(
          id: id,
          title: title,
          content: content,
          data: data,
        );

  /// ✅ لتحويل NoteModel → NoteEntity
  NoteEntity toEntity() {
    return NoteEntity(
      id: id,
      title: title,
      content: content,
      data: data,
    );
  }

  /// fromJson
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as int,
      title: json['title'] as String,
      content: json['content'] as String,
      data: json['data'] as String,
    );
  }

  /// toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'data': data,
    };
  }
}