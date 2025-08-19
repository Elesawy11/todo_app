import 'package:objectbox/objectbox.dart';

@Entity()
class NoteModelBox {
  int id;
   String title;
   String content;
   String date;
   int color;
  NoteModelBox({
    required this.title,
    required this.content,
    required this.date,
    required this.color,
    this.id = 0,
  });
}
