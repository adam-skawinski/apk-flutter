bool isValidEmail(String email) {
  const String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  return RegExp(pattern).hasMatch(email);
}

bool isValidFullName(String fullName) {
  return fullName.isNotEmpty || fullName.length < 250;
}

bool isValidPassword(String password) {
  const String pattern =
      r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$";
  return RegExp(pattern).hasMatch(password);
}

bool isValidConfirmPassword(String password, String confirmPassword) {
  return password == confirmPassword || confirmPassword.isNotEmpty;
}
