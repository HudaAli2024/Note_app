class NoteModel {
  final String id;
  final String title;
  final String content;
  final String date;
  final String time;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.time,
  });

  factory NoteModel.fromJson(json) {
    return NoteModel(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      date: json['date'],
      time: json['time'],
    );
  }

  toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'date': date,
      'time': time,
    };
  }
}
