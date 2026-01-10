import 'package:dsw55184/views/home/home_view.dart';
import 'package:dsw55184/views/login/login_view.dart';
import 'package:dsw55184/views/register/register_view.dart';
import 'package:flutter/material.dart';

class AppNavigator {
  static void navigateToBack(BuildContext context) {
    Navigator.pop(context);
  }

  static void navigateToLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginView()),
    );
  }

  static void navigateToRegister(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterView()),
    );
  }

  static void navigateToHome(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HomeView()),
    );
  }
}
