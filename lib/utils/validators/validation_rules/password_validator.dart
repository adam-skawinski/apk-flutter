import 'package:dsw55184/utils/my_texts.dart';

class PasswordValidator {
  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    if (value.length < 8) {
      return MyTexts.passwordLength;
    }
    if ((checkValue != null) && (value != checkValue)) {
      return MyTexts.confirmMessageError; //TODO: refactor
    }
    return null;
  }
}
