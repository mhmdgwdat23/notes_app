class NotesEntity {
  final String title;
  final String content;
  final DateTime time = DateTime.now();
  NotesEntity({required this.title, required this.content});

  factory NotesEntity.fromAdding({String? title, String? content}) {
    if ((title != null) || (content != null)) {
      return NotesEntity(title: title!, content: content!);
    } else {
      return NotesEntity(title: "null", content: "null");
    }
  }
}
