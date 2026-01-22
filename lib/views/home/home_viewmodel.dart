import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeViewModel with ChangeNotifier {
  final NoteService _noteService;
  final AuthService _authService;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  String? _error;
  List<Note> _notes = [];

  HomeViewModel(this._noteService, this._authService);

  List<Note> get notes => _notes;

  bool get isLoading => _isLoading;

  String? get error => _error;

  GlobalKey<FormState> get formKey => _formKey;

  Future<List<Note>> getNotes() async {
    return _noteService.getAllNotes();
  }

  Future<void> deleteNote(int noteId) async {
    await _noteService.deleteNoteById(id: noteId);
    _notes = await _noteService.getAllNotes();
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.logout();
  }

  Future<void> loadNotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    await Future<void>.delayed(
      const Duration(seconds: 1),
    ); // WARRING: Only for debug/dev
    try {
      _notes = await _noteService.getAllNotes();
    } catch (err) {
      _error = 'Error: $err';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
