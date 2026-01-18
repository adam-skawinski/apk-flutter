class ConfirmPasswordValidator {
  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return 'Hasło jest wymagany.';
    }
    if (value != checkValue) {
      return 'Hasła muszą być identyczne.';
    }
    return null;
  }
}
