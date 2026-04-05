import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/note_entity.dart';
import '../bloc/notes_bloc.dart';
import '../bloc/notes_event.dart';

class UpdateNotePage extends StatefulWidget {
  final NoteEntity note;

  /// ✨ نستقبل النوت التي نريد تعديلها
  const UpdateNotePage({super.key, required this.note});

  @override
  State<UpdateNotePage> createState() => _UpdateNotePageState();
}

class _UpdateNotePageState extends State<UpdateNotePage> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();

    /// ✨ نملأ الكنترولرات بقيم الملاحظة القديمة
    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Note"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 حقل العنوان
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

            /// 🔹 حقل المحتوى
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

            /// 🔥 زر التعديل
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (titleController.text.isEmpty ||
                      contentController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill all fields"),
                      ),
                    );
                    return;
                  }

                  /// 🔥 نعيد إنشاء نوت جديدة بنفس الـ ID القديم
                  final updatedNote = NoteEntity(
                    id: widget.note.id,              // ID ثابت
                    title: titleController.text,     // العنوان الجديد
                    content: contentController.text, // المحتوى الجديد
                    data: widget.note.data,          // التاريخ يبقى كما هو
                  );

                  /// 🔥 نرسل الحدث إلى البلوك
                  context.read<NotesBloc>().add(UpdateNoteEvent(updatedNote));

                  Navigator.pop(context);
                },
                child: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}