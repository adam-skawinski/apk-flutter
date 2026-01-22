import 'package:dsw55184/data/services/auth_service.dart';
import 'package:flutter/cupertino.dart';

class RegisterViewModel with ChangeNotifier {
  final AuthService _authService;
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  RegisterViewModel(this._authService);

  GlobalKey<FormState> get formKey => _formKey;

  Future<bool> singIn() async {
    if(!_formKey.currentState!.validate()) return false;
    return _authService.register();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
