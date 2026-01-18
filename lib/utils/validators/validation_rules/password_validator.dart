class PasswordValidator {
  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return 'Hasło jest wymagane.';
    }
    if (value.length < 8) {
      return 'Wymagane 8 znaków.';
    }
    if ((checkValue != null) && (value != checkValue)) {
      return 'brawniness hasło'; //TODO: refactor
    }
    return null;
  }
}
