class DescriptionNoteValidator {
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Description is requier';
    }
    return null;
  }
}
