
class FullNameOrEmailValidator {
  static String? validate(String? value, String? checkValue) {
    if ((checkValue != null) && (value != checkValue)) {
      return 'Niepoprawne dane.';
    }
    if (value == null || value.isEmpty) {
      return 'Pole jest wymagane.';
    }
    return null;
  }
}
