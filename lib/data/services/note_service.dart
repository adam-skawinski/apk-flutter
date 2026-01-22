import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/data/tables_column/note_fields.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

//TODO: create docs
class NoteService {
  static Database? _db;
  static final NoteService instance = NoteService._instance();

  NoteService._instance();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, 'notes.db');
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: _onCreate,
    );
    return database;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${NoteFields.tableName} (
        ${NoteFields.id} ${NoteFields.idType},
        ${NoteFields.title} ${NoteFields.titleType},
        ${NoteFields.description} ${NoteFields.descriptionType},
        ${NoteFields.lastModified} ${NoteFields.lastModifiedType}
      )
    ''');
  }

  //// Add task
  ////
  //// [title] - (string) title of notes
  //// [description] - (String) description for notes
  Future<void> createNote({
    required String title,
    required String description,
  }) async {
    final db = await database;
    await db.insert(NoteFields.tableName, {
      NoteFields.title: title,
      NoteFields.description: description,
      NoteFields.lastModified: DateTime.now().toIso8601String(),
    });
  }

  //// [@return] - Return all notes
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final noteMaps = await db.query(
      NoteFields.tableName,
      orderBy: '${NoteFields.lastModified} DESC',
    );
    if (noteMaps.isEmpty) return [];
    return [for (final note in noteMaps) Note.fromMap(note)];
  }

  Future<Note?> getNoteById({required int id}) async {
    final db = await database;
    final noteMap = await db.query(
      NoteFields.tableName,
      where: '${NoteFields.id} = ?',
      whereArgs: [id],
    );
    if (noteMap.isEmpty) return null;
    return Note.fromMap(noteMap.first);
  }

  Future<void> updateNote({
    required int id,
    required String title,
    required String description,
  }) async {
    final db = await database;
    await db.transaction(
      (txn) => txn.update(
        NoteFields.tableName,
        {
          NoteFields.title: title,
          NoteFields.description: description,
          NoteFields.lastModified: DateTime.now().toIso8601String(),
        },
        where: '${NoteFields.id} = ?',
        whereArgs: [id],
      ),
    );
  }

  Future<int> deleteNoteById({required int id}) async {
    final db = await database;
    return db.delete(
      NoteFields.tableName,
      where: '${NoteFields.id} = ?',
      whereArgs: [id],
    );
  }

  Future<void> onClose() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
    }
  }
}
