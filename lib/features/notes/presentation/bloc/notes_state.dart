import 'package:equatable/equatable.dart';
import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';

/// الحالة الأساسية
abstract class NotesState extends Equatable {
  @override
  List<Object?> get props => [];
}

/// حالة البداية
class NotesInitial extends NotesState {}

/// حالة التحميل
class NotesLoading extends NotesState {}

/// حالة عند وصول البيانات
class NotesLoaded extends NotesState {
  final List<NoteEntity> notes;

  NotesLoaded(this.notes);

  @override
  List<Object?> get props => [notes];
}

/// حالة عند حدوث خطأ
class NotesError extends NotesState {
  final String message;

  NotesError(this.message);

  @override
  List<Object?> get props => [message];
}