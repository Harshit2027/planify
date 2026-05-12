import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserCredential> login({required String email, required String password});
  Future<void> saveUserLogin(User user, String email);
}

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseHelper firebaseHelper;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.firebaseHelper,
    required this.authLocalDatasource,
  });

  @override
  Future<UserCredential> login({required String email, required String password}) {
    return firebaseHelper.login(email: email, password: password);
  }

  @override
  Future<void> saveUserLogin(User user, String email) async {
    final token = await user.getIdToken() ?? '';
    await authLocalDatasource.saveLoginCredential(
      UserModel(
        uid: user.uid,
        email: user.email ?? email,
        token: token,
      ),
    );
  }
}
