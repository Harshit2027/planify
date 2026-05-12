import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:planify/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class AppPrefs {
  final SharedPreferences prefs;

  AppPrefs(this.prefs);

  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userModelKey = 'user_model';

  Future<void> setJsonData(String key, Map<String, dynamic>? json) async {
    if (json == null || json.isEmpty) {
      await prefs.remove(key);
      return;
    }
    await prefs.setString(key, jsonEncode(json));
  }

  Map<String, dynamic>? getJsonData(String key) {
    final value = prefs.getString(key);
    if (value == null || value.isEmpty) return null;
    final decoded = jsonDecode(value);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    return null;
  }

  Future<void> setIsLoggedIn(bool isLoggedIn) async {
    await prefs.setBool(_isLoggedInKey, isLoggedIn);
  }

  bool get isLoggedIn => prefs.getBool(_isLoggedInKey) ?? false;

  Future<void> setUser(UserModel? user) async {
    await setJsonData(_userModelKey, user?.toJson());
  }

  UserModel? get user {
    final json = getJsonData(_userModelKey);
    if (json == null) return null;
    return UserModel.fromJson(json);
  }

  Future<void> clearAuth() async {
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_userModelKey);
  }
}
