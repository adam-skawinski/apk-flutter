
import 'package:dsw55184/utils/my_texts.dart';

class FullNameOrEmailValidator {
  static String? validate(String? value, String? checkValue) {
    if ((checkValue != null) && (value != checkValue)) {
      return MyTexts.invalidValues;
    }
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    return null;
  }
}
