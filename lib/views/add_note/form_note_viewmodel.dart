import 'package:dsw55184/data/models/note.dart';
import 'package:dsw55184/data/services/note_service.dart';
import 'package:flutter/material.dart';

class FormNoteViewModel extends ChangeNotifier {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final NoteService _service;
  final Note? _note;

  bool _isSaving = false;

  bool get isSaving => _isSaving;

  bool get isEditingMode => _note != null;

  GlobalKey<FormState> get formKey => _formKey;

  FormNoteViewModel(this._service, {Note? note}) : _note = note {
    if (isEditingMode) {
      titleController.text = note!.title;
      descriptionController.text = note.description;
    }
  }

  Future<bool> saveNote() async {
    if (!formKey.currentState!.validate()) return false;
    _isSaving = true;
    notifyListeners();
    if (isEditingMode) {
      await _service.updateNote(
        id: _note!.id!,
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
      );
    } else {
      await _service.createNote(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
      );
    }
    _isSaving = false;
    notifyListeners();
    return true;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
