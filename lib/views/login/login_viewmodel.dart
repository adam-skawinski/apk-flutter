import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginViewModel with ChangeNotifier {
  final AuthService _authService;
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // TODO: Only for debug/dev
  final String _validEmail = 'example@example.com';
  final String _validPassword = 'VeryStrongPassword';

  LoginViewModel(this._authService);

  GlobalKey<FormState> get formKey => _formKey;

  String get validEmail => _validEmail;

  String get validPassword => _validPassword;

  Future<bool> onSignInPressed() async {
    if (!_formKey.currentState!.validate()) return false;
    await _authService.login();
    return true;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
