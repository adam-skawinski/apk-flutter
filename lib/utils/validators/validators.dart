import 'package:dsw55184/utils/validators/validation_rules/confirm_password_validator.dart';
import 'package:dsw55184/utils/validators/validation_rules/description_note_validator.dart';
import 'package:dsw55184/utils/validators/validation_rules/email_validator.dart';
import 'package:dsw55184/utils/validators/validation_rules/full_name_or_email.dart';
import 'package:dsw55184/utils/validators/validation_rules/full_name_validator.dart';
import 'package:dsw55184/utils/validators/validation_rules/password_validator.dart';
import 'package:dsw55184/utils/validators/validation_rules/title_note_validator.dart';

class FormValidators {
  static String? fullNameOrEmail(String? value, [String? checkValue]) =>
      FullNameOrEmailValidator.validate(value, checkValue);

  static String? email(String? value, [String? checkValue]) =>
      EmailValidator.validate(value, checkValue);

  static String? password(String? value, [String? checkValue]) =>
      PasswordValidator.validate(value, checkValue);

  static String? fullName(String? value) => FullNameValidator.validate(value);

  static String? confirmPassword(String? value, [String? checkValue]) =>
      ConfirmPasswordValidator.validate(value, checkValue);

  static String? titleNote(String? value) => TitleNoteValidator.validate(value);

  static String? descriptionNote(String? value) =>
      DescriptionNoteValidator.validate(value);
}
