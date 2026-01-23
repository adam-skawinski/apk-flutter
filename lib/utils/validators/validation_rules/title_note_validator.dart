import 'package:dsw55184/utils/my_texts.dart';

class TitleNoteValidator {
  static String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return MyTexts.required;
    }
    return null;
  }
}
