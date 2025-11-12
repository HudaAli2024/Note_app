import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:note_app/core/constant/colors.dart';
import 'package:note_app/model/note_model.dart';
import 'package:note_app/view/screen/note_view.dart';

class NoteLIstItem extends StatelessWidget {
  final NoteModel noteModel;
  final Function onDelete;
  final Function onupdate;
  const NoteLIstItem({
    super.key,
    required this.noteModel,
    required this.onDelete,
    required this.onupdate,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      startActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              onDelete();
            },
            icon: Icons.delete,
            backgroundColor: Colors.transparent,
          ),
        ],
      ),
      endActionPane: ActionPane(
        motion: const StretchMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              onupdate();
            },
            icon: Icons.edit,
            backgroundColor: Colors.transparent,
          ),
        ],
      ),
      child: Container(
        margin: EdgeInsets.only(bottom: 15),
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: AppColors.secondery,
        ),

        child: ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NoteView(noteModel: noteModel),
              ),
            );
          },
          title: Text(
            noteModel.title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const SizedBox(width: double.infinity),
                  Text(noteModel.content, maxLines: 1),
                ],
              ),
              const SizedBox(height: 10),
              Text(noteModel.date),
              Text(noteModel.time),
            ],
          ),
        ),
      ),
    );
  }
}
