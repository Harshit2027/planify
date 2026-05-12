import 'package:injectable/injectable.dart';
import 'package:planify/data/datasource/local/app_prefs.dart';
import 'package:planify/data/models/user_model.dart';

@lazySingleton
class AuthLocalDatasource {
  final AppPrefs appPrefs;

  AuthLocalDatasource(this.appPrefs);

  Future<void> saveLoginCredential(UserModel user) async {
    await appPrefs.setIsLoggedIn(true);
    await appPrefs.setUser(user);
  }

  Future<bool> hasSavedLogin() async {
    return appPrefs.isLoggedIn;
  }

  UserModel? getSavedUser() {
    return appPrefs.user;
  }

  Future<void> clearLoginCredential() async {
    await appPrefs.clearAuth();
  }
}
