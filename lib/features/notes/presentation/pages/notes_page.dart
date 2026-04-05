import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/notes_bloc.dart';
import '../bloc/notes_event.dart';
import '../bloc/notes_state.dart';
import 'update_note_page.dart';
import 'add_note_page.dart';

/// صفحة عرض كل الملاحظات
class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Notes"),
        centerTitle: true,
      ),

      /// زر إضافة ملاحظة جديدة
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          /// عند الضغط → فتح صفحة إضافة Note جديدة
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddNotePage()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: BlocBuilder<NotesBloc, NotesState>(
        builder: (context, state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NotesError) {
            return Center(child: Text(state.message));
          }

          if (state is NotesLoaded) {
            final notes = state.notes;

            if (notes.isEmpty) {
              return const Center(
                child: Text(
                  "No notes yet...",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              );
            }

            /// 🔥 هنا قائمة الملاحظات — بعد التحديث
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return GestureDetector(
                  onTap: () {
                    /// عند الضغط على الملاحظة → نفتح صفحة التعديل
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateNotePage(note: note),
                      ),
                    );
                  },

                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.all(16),

                    /// تصميم الكارت
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 🔹 العنوان
                        Text(
                          note.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        /// 🔹 المحتوى
                        Text(
                          note.content,
                          style: const TextStyle(fontSize: 15),
                        ),

                        const SizedBox(height: 8),

                        /// 🔹 التاريخ
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            note.data,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}