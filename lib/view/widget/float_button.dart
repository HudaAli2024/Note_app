
import 'package:flutter/material.dart';
import 'package:note_app/view/screen/add_note_view.dart';

class FloatButton extends StatelessWidget {
  final Function addNewNote;
  const FloatButton({super.key,
    required this.addNewNote,
    required  Function() onAdd});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => AddNoteView(
              onPressed: (title, content) {
                addNewNote(title, content);
              },
            ),
          );
        },
        child: Icon(Icons.add),
      );
  }
}