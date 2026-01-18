import 'package:dsw55184/utils/regex_patterns.dart';

class EmailValidator {
  static bool isValid(String email) {
    return RegExp(RegexPatterns.email).hasMatch(email);
  }

  static String? validate(String? value, String? checkValue) {
    if ((checkValue != null) && (value != checkValue)) {
      return 'Niepoprawny email.';
    }
    if (value == null || value.isEmpty) {
      return 'Email jest wymagany.';
    }
    if (!isValid(value.trim())) {
      return 'Podaj prawidłowy adres email.';
    }
    return null;
  }
}
