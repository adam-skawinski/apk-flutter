import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeViewModel with ChangeNotifier {
  final NoteService _service;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  String? _error;
  List<Note> _notes = [];

  HomeViewModel(this._service);

  List<Note> get notes => _notes;

  bool get isLoading => _isLoading;

  String? get error => _error;

  GlobalKey<FormState> get formKey => _formKey;

  Future<List<Note>> getNotes() async {
    return _service.getAllNotes();
  }

  Future<void> onAddNotePressed(BuildContext context) async {
    context.go(AppRoutesPath.addNote);
  }

  Future<void> onDeleteNotePressed(BuildContext context, int noteId) async {
    await _service.deleteNoteById(id: noteId);
    _notes = await _service.getAllNotes();
    notifyListeners();
  }

  Future<void> onLogout(BuildContext context) async {
    await AuthService.logout(context: context);
  }

  Future<void> loadNotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    await Future<void>.delayed(
        const Duration(seconds: 1)); // WARRING: Only for debug/dev
    try {
      _notes = await _service.getAllNotes();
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
