import 'package:flutter/material.dart';
import 'package:todo_app/features/add_note/logic/models/note_model_box.dart';
import '../../add_note/logic/models/note_model.dart';
import 'widgets/edit_note_body.dart';

class EditNoteScreen extends StatelessWidget {
  const EditNoteScreen({
    super.key,
    required this.noteModel,
  });
  final NoteModelBox noteModel;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: EditNoteBody(
        noteModel: noteModel,
      ),
    ));
  }
}
