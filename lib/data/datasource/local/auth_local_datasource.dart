import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatasource {
  AuthLocalDatasource._();

  static final AuthLocalDatasource instance = AuthLocalDatasource._();

  static const String _isLoggedInKey = 'is_logged_in';
  static const String _uidKey = 'auth_uid';
  static const String _emailKey = 'auth_email';
  static const String _tokenKey = 'auth_token';

  Future<void> saveLoginCredential({
    required String uid,
    required String email,
    required String token,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, true);
    await prefs.setString(_uidKey, uid);
    await prefs.setString(_emailKey, email);
    await prefs.setString(_tokenKey, token);
  }

  Future<bool> hasSavedLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  Future<void> clearLoginCredential() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_uidKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_tokenKey);
  }
}
