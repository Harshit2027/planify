import 'package:planify/data/datasource/local/app_prefs.dart';
import 'package:planify/data/models/user_model.dart';

class AuthLocalDatasource {
  AuthLocalDatasource._();

  static final AuthLocalDatasource instance = AuthLocalDatasource._();

  Future<void> saveLoginCredential(UserModel user) async {
    // await AppPrefs.instance.setIsLoggedIn(true);
    // await AppPrefs.instance.setUser(user);
    AppPrefs.instance.isLoggedIn=true;
    AppPrefs.instance.user=user;
  }

  Future<bool> hasSavedLogin() async {
    return AppPrefs.instance.isLoggedIn;
  }

  UserModel? getSavedUser() {
    return AppPrefs.instance.user;
  }

  Future<void> clearLoginCredential() async {
    await AppPrefs.instance.clearAuth();
  }
}
