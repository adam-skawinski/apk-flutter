import 'package:dsw55184/utils/my_texts.dart';

class ConfirmPasswordValidator {
  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    if (value != checkValue) {
      return MyTexts.confirmMessageError;
    }
    return null;
  }
}
