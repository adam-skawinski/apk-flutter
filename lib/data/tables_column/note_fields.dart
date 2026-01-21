abstract class NoteFields {
  static const String tableName = 'notes';

  // Table columns
  static const String id = 'id';
  static const String title = 'title';
  static const String description = 'description';
  static const String lastModified = 'last_modified';

  // Table types
  static const String idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
  static const String titleType = 'TEXT NOT NULL';
  static const String descriptionType = 'TEXT NOT NULL';
  static const String lastModifiedType = 'TEXT NOT NULL';
}
