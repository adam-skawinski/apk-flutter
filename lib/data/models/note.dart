import 'package:dsw55184/data/tables_column/note_fields.dart';

class Note {
  final int? id;
  final String title;
  final String description;
  final DateTime lastModified;

  Note({
    required this.title,
    required this.description,
    required this.lastModified,
    this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      NoteFields.id: id,
      NoteFields.title: title,
      NoteFields.description: description,
      NoteFields.lastModified: lastModified,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map[NoteFields.id] as int?,
      title: map[NoteFields.title] as String,
      description: map[NoteFields.description] as String,
      lastModified: DateTime.parse(map[NoteFields.lastModified] as String),
    );
  }

  @override
  String toString() {
    return 'Note{${NoteFields.id}: $id, ${NoteFields.title}: $title, ${NoteFields.description}: $description, ${NoteFields.lastModified}:${lastModified.toLocal()}';
  }
}
