import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/services/auth_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class RegisterViewModel with ChangeNotifier {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  GlobalKey<FormState> get formKey => _formKey;

  Future<void> onSingUpPressed(BuildContext context) async {
    await AuthService.register(context: context, formKey: formKey);
  }

  void onLoginPressed(BuildContext context) {
    context.go(AppRoutesPath.login);
  }

  void onBackButtonPressed(BuildContext context) {
    context.go(AppRoutesPath.login);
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
