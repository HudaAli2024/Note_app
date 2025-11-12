import 'package:flutter/material.dart';
import 'package:note_app/core/shared/buttons.dart';
import 'package:note_app/core/shared/custom_textForm_filed.dart';
import 'package:note_app/data/local_data_source.dart';
import 'package:note_app/model/note_model.dart';

class AddNoteView extends StatelessWidget {
  const AddNoteView({super.key, required this.onPressed});
  final Function onPressed; //تقبل اي عدد من الوسائط
  static TextEditingController title = TextEditingController();
  static TextEditingController content = TextEditingController();
  static GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Container(
        padding: EdgeInsets.only(top: 20, right: 10, left: 10),
        child: Center(
          child: Column(
            children: [
              Text('New Note', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 10),
              CustomTextFormField(controrller: title, name: 'title'),
              const SizedBox(height: 10),
              CustomTextFormField(
                controrller: content,
                name: 'content',
                istitle: false,
              ),
              const SizedBox(height: 10),
              CustomGeneralButton(
                onPressed: () async {
                  if (formkey.currentState!.validate()) {
                    NoteModel noteModel = NoteModel(
                      id: DateTime.now().toString(),
                      title: title.text,
                      content: content.text,
                      date:
                          '${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}',
                      time:
                          '${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second}',
                    );
                    if (await LocalDataSource.addNote(noteModel)) {
                      title.clear();

                      content.clear();
                      onPressed;

                      Navigator.pop(context);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Note added successfully'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Failed to add note'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
                name: "Add Note",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
