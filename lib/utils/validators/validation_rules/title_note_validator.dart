class TitleNoteValidator {
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Title is requier';
    }
    return null;
  }
}
