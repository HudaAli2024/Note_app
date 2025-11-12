import 'package:flutter/material.dart';
import 'package:note_app/model/note_model.dart';

class NoteCounter extends StatelessWidget {
  const NoteCounter({
    super.key,
    required this.data,
  });

  final List<NoteModel> data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 15, right: 15, left: 15),
      child: data.isEmpty
          ? Text(
              'Notes is Empty',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )
          : data.length == 1
          ? Text(
              'One Note',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )
          : Text(
              '${data.length} notes',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}
