import 'package:dsw55184/utils/my_texts.dart';
import 'package:dsw55184/utils/regex_patterns.dart';

class EmailValidator {
  static bool isValid(String email) {
    return RegExp(RegexPatterns.email).hasMatch(email);
  }

  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    if ((checkValue != null) && (value != checkValue)) {
      return MyTexts.invalidEmail;
    }

    if (!isValid(value.trim())) {
      return MyTexts.invalidEmail;
    }
    return null;
  }
}
