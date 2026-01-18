class FullNameValidator {
  static bool isValid(String fullName) {
    return fullName.isNotEmpty && fullName.length <= 250;
  }

  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Imię i nazwisko są wymagane';
    }
    if (!isValid(value.trim())) {
      return 'Imię/nazwisko nie może przekraczać 250 znaków';
    }
    return null;
  }
}
