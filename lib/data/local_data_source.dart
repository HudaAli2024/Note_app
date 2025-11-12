import 'dart:convert';
import 'package:note_app/main.dart';
import 'package:note_app/model/note_model.dart';

class LocalDataSource {
  static String CACHED_NOTES = "CACHED_NOTES";
  static Future<bool> addNote(NoteModel newNote) async {
    try {
      final notes = await getNotes();
      notes.add(newNote);
      saveAllNotes(notes);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> deleteNote(String id) async {
    try {
      List<NoteModel> notes = await getNotes();
      notes.removeWhere((element) => element.id == id);
      saveAllNotes( notes);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> updateNote(String id, NoteModel newNote) async {
    try {
      List<NoteModel> notes = await getNotes();
      notes = notes.map<NoteModel>((e) => e.id == id ? newNote : e).toList();
      saveAllNotes(notes);
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<NoteModel>> getNotes() async {
    final jsonData = sharedPreferences!.getString(CACHED_NOTES);
    if (jsonData == null) {
      return Future.value([]);
    }
    else {
      List jsonToList = jsonDecode(jsonData);
      return Future .value(
          jsonToList.map<NoteModel>((jsonNote) => NoteModel.fromJson(jsonNote)).toList());
    }

  }


  static saveAllNotes(List<NoteModel> notes) {
    final listToJson = notes.map((note) => note.toJson()).toList(); 
    final jsonNotes = jsonEncode(listToJson);
    sharedPreferences!.setString(CACHED_NOTES, jsonNotes);
  }
}

