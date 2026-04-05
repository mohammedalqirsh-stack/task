import 'package:flutter_exercise/features/notes/domain/entities/note_entity.dart';
import 'package:equatable/equatable.dart';
abstract class NotesEvent extends Equatable {
  const NotesEvent();

  @override
  List<Object> get props => [];
}


class GetNotesEvent extends NotesEvent {}

class AddNoteEvent extends NotesEvent {
  final NoteEntity note;

  const AddNoteEvent(this.note);

  @override
  List<Object> get props => [note];
} 

class UpdateNoteEvent extends NotesEvent {
  final NoteEntity note;

  const UpdateNoteEvent(this.note);

  @override
  List<Object> get props => [note];
}

class DeleteNoteEvent extends NotesEvent {
  final int id;

  const DeleteNoteEvent(this.id);

  @override
  List<Object> get props => [id];
}
