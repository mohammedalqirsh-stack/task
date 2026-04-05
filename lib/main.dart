import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_exercise/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:flutter_exercise/features/notes/presentation/bloc/notes_event.dart';

import 'package:flutter_exercise/features/notes/presentation/pages/notes_page.dart';

import 'package:flutter_exercise/features/notes/domain/usecases/get_notes.dart';
import 'package:flutter_exercise/features/notes/domain/usecases/add_note.dart';
import 'package:flutter_exercise/features/notes/domain/usecases/update_note.dart';
import 'package:flutter_exercise/features/notes/domain/usecases/delete_note.dart';

import 'package:flutter_exercise/features/notes/data/datasources/notes_local_data_source.dart';
import 'package:flutter_exercise/features/notes/data/repositories/notes_repository_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1) نجهز SharedPreferences
  final prefs = await SharedPreferences.getInstance();

  final localDataSource = NotesLocalDataSourceImpl(prefs);

  final notesRepository = NotesRepositoryImpl(localDataSource: localDataSource);

  final getNotes = GetNotes(notesRepository);
  final addNote = AddNote( notesRepository); 
  final updateNoteUseCase = UpdateNoteUseCase(repository: notesRepository);
  final deleteNoteUseCase = DeleteNoteUseCase(repository: notesRepository);

  // 5) نشغل التطبيق و نمرر الـ use cases
  runApp(
    MyApp(
      getNotes: getNotes,
      addNote: addNote,
      updateNoteUseCase: updateNoteUseCase,
      deleteNoteUseCase: deleteNoteUseCase,
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNoteUseCase updateNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;

  const MyApp({
    super.key,
    required this.getNotes,
    required this.addNote,
    required this.updateNoteUseCase,
    required this.deleteNoteUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => NotesBloc(
            getNotes: getNotes,
            addNote: addNote,
            updateNoteUseCase: updateNoteUseCase,
            deleteNoteUseCase: deleteNoteUseCase,
          )..add(GetNotesEvent()), // أول ما يشتغل البلوك يجيب الملاحظات
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Notes App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const NotesPage(),
      ),
    );
  }
}