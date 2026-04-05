import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_exercise/features/notes/domain/usecases/delete_note.dart';
import 'package:flutter_exercise/features/notes/domain/usecases/update_note.dart';

import '../../domain/usecases/get_notes.dart';
import '../../domain/usecases/add_note.dart';

import 'notes_event.dart';
import 'notes_state.dart';

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  /// 🎯 UseCases بالأسماء الموجودة عندك
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNoteUseCase updateNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;

  NotesBloc({
    required this.getNotes,
    required this.addNote,
    required this.updateNoteUseCase,
    required this.deleteNoteUseCase,
  }) : super(NotesInitial()) {
    /// 📌 حدث جلب الملاحظات
    on<GetNotesEvent>((event, emit) async {
      emit(NotesLoading());
      final notes = await getNotes();
      emit(NotesLoaded(notes));
    });

    /// 📌 حدث إضافة ملاحظة
    on<AddNoteEvent>((event, emit) async {
      emit(NotesLoading());
      await addNote(event.note);
      final notes = await getNotes();
      emit(NotesLoaded(notes));
    });

    /// 📌 حدث التعديل
    on<UpdateNoteEvent>((event, emit) async {
      emit(NotesLoading()); 
      await updateNoteUseCase(event.note);
      final notes = await getNotes();
      emit(NotesLoaded(notes));
    });

    /// 📌 حدث الحذف
    on<DeleteNoteEvent>((event, emit) async {
      emit(NotesLoading());
      await deleteNoteUseCase(event.id as String);
      final notes = await getNotes();
      emit(NotesLoaded(notes));
    });
  }
}
