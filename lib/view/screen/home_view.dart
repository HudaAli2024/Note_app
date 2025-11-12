import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:note_app/core/constant/colors.dart';
import 'package:note_app/data/local_data_source.dart';
import 'package:note_app/model/note_model.dart';
import 'package:note_app/view/screen/add_note_view.dart';
import 'package:note_app/view/widget/float_button.dart';
import 'package:note_app/view/widget/note_lIstItem.dart';
import 'package:note_app/view/screen/edit_view.dart';
import 'package:note_app/view/widget/notes_counter.dart';
import 'package:note_app/view/widget/search.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<NoteModel> data = [];
  // add note function
  void addNoteAndRefresh(String title, String content) async {
    final NoteModel newNote = NoteModel(
      id: DateTime.now().toString(),
      title: title,
      content: content,
      date:
          '${DateTime.now().year}/${DateTime.now().month}/${DateTime.now().day}',
      time:
          '${DateTime.now().hour}:${DateTime.now().minute}:${DateTime.now().second}',
    );

    if (await LocalDataSource.addNote(newNote)) {
      getData(); // إعادة تحميل البيانات
      setState(() {}); // إعادة بناء الواجهة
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

  // delete note item function
  void deleteNote(NoteModel noteModel) async {
    if (await LocalDataSource.deleteNote(noteModel.id)) {
      getData();
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Note deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete note'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  //update note function
  void updateNote(NoteModel note, String newtitle, String newcontent) async {
    final NoteModel newNote = NoteModel(
      id: note.id,
      title: newtitle,
      content: newcontent,
      date: note.date,
      time: note.time,
    );
    if (await LocalDataSource.updateNote(note.id, newNote)) {
      getData();
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Note updated successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update note'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void getData() async {
    data = await LocalDataSource.getNotes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: PopupMenuButton(
          itemBuilder: (context) {
            return [];
          },
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        title: const Text('Note App'),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: Search(data: data),
              );
            },
            icon: const Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: data.isEmpty
          ? Center(
              child: Lottie.asset('asset/lottie/Notebook.json', height: 200),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoteCounter(data: data),
                Expanded(
                  child: RefreshIndicator(
                    child: ListView.builder(
                      padding: EdgeInsets.all(15),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final note = data[index];
                        return NoteLIstItem(
                          noteModel: note,
                          onDelete: () {
                            deleteNote(note);
                          },
                          onupdate: () {
                            showBottomSheet(
                              context: context,
                              builder: (context) {
                                return EditNote(
                                  onPressed: (title, content) {
                                    updateNote(note, title, content);
                                  },
                                  note: note,
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    onRefresh: () async => getData(),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatButton(
        onAdd: () {
          getData(); 
        },
        addNewNote: () {
          showBottomSheet(
            context: context,
            builder: (context) {
              return AddNoteView(onPressed: addNoteAndRefresh);
            },
          );
        },
      ),
    );
  }
}
