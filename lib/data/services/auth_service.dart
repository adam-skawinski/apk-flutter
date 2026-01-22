import 'package:dsw55184/data/services/shared_preferences_service.dart';

class AuthService {
  static final AuthService instance = AuthService._instance(
    SharedPreferencesService.instance,
  );
  final SharedPreferencesService _service;

  AuthService._instance(this._service);

  Future<bool> login() async {
    await _service.saveLoginStatus(value: true);
    return true;
  }

  Future<void> logout() async {
    await _service.logout();
  }

  Future<bool> register() async {
    await _service.saveLoginStatus(value: true);
    return true;
  }

  Future<bool> isLoggedIn() async {
    return _service.getLoginStatus();
  }
}
