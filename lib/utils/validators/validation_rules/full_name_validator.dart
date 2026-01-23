import 'package:dsw55184/utils/my_texts.dart';

class FullNameValidator {
  static bool isValid(String fullName) {
    return fullName.isNotEmpty && fullName.length <= 250;
  }

  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return MyTexts.invalidValues;
    }
    if (!isValid(value.trim())) {
      return MyTexts.invalidValues;
    }
    return null;
  }
}
