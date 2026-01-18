import 'package:dsw55184/app/app_routes_path.dart';
import 'package:dsw55184/data/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthService {
  static Future<bool> login({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
  }) async {
    if (!formKey.currentState!.validate()) return false;
    await SharedPreferencesService.saveLoginStatus(value: true);
    context.go(AppRoutesPath.home);
    return true;
  }

  static Future<void> logout({required BuildContext context}) async {
    await SharedPreferencesService.logout();
    context.go(AppRoutesPath.login);
  }

  static Future<bool> register({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
  }) async {
    if (!formKey.currentState!.validate()) return false;
    await SharedPreferencesService.saveLoginStatus(value: true);
    context.go(AppRoutesPath.home);
    return true;
  }
}
