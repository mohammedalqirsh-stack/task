import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note_entity.dart';
import '../bloc/notes_bloc.dart';
import '../bloc/notes_event.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  /// 🔹 الكنترولرات لحفظ النصوص
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Note"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 حقل عنوان الملاحظة
            const Text(
              "Title",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Enter title...",
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 حقل محتوى الملاحظة
            const Text(
              "Content",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Write your note...",
              ),
            ),

            const SizedBox(height: 30),

            /// 🔹 زر إضافة الملاحظة
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  /// تأكد أن الحقول ليست فارغة
                  if (titleController.text.isEmpty ||
                      contentController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill all fields"),
                      ),
                    );
                    return;
                  }

                  /// 🔥 إنشاء NoteEntity جديدة
                  final note = NoteEntity(
                    id: DateTime.now().millisecondsSinceEpoch, // ID unique
                    title: titleController.text,
                    content: contentController.text,
                    data: DateTime.now().toString(), // تاريخ الإنشاء
                  );

                  /// 🔥 إرسال حدث إضافة نوت للبلوك
                  context.read<NotesBloc>().add(AddNoteEvent(note));

                  /// الرجوع بعد الإضافة
                  Navigator.pop(context);
                },
                child: const Text("Add Note"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}