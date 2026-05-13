import 'package:firebase_auth/firebase_auth.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/models/user_model.dart';

class AuthRepository {
  /// LOGIN
  Future<void> login({required String email, required String password}) async {
    final credential = await FirebaseService.instance.login(email: email, password: password);

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(code: 'user-null', message: 'Unable to login. Please try again.');
    }

    final token = await user.getIdToken() ?? '';

    await AuthLocalDatasource.instance.saveLoginCredential(UserModel(uid: user.uid, email: user.email ?? email, token: token));
  }

  /// REGISTER
  Future<void> register({required String email, required String password}) async {
    final credential = await FirebaseService.instance.register(email: email, password: password);

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(code: 'user-null', message: 'Unable to register user.');
    }

    final token = await user.getIdToken() ?? '';

    await AuthLocalDatasource.instance.saveLoginCredential(UserModel(uid: user.uid, email: user.email ?? email, token: token));
  }

  /// LOGOUT
  Future<void> logout() async {
    await FirebaseService.instance.logout();

    await AuthLocalDatasource.instance.clearLoginCredential();
  }

  /// CHECK LOGIN
  Future<bool> isLoggedIn() async {
    return await AuthLocalDatasource.instance.hasSavedLogin();
  }

  /// GET USER
  UserModel? getCurrentUser() {
    return AuthLocalDatasource.instance.getSavedUser();
  }
}
