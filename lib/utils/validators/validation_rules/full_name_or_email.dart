import 'package:dsw55184/utils/my_texts.dart';

class FullNameOrEmailValidator {
  static String? validate(String? value, String? checkValue) {
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    if ((checkValue != null) && (value != checkValue)) {
      return MyTexts.invalidValues;
    }

    return null;
  }
}
