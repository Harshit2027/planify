import 'package:get_it/get_it.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/repository/auth_repository.dart';
import 'package:planify/data/repository/product_repository.dart';

final sl = GetIt.instance;

Future<void> initDi() async {
  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseHelper: FirebaseHelper.helper,
      authLocalDatasource: AuthLocalDatasource.instance,
    ),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      sqlHelper: SqlHelper.helper,
    ),
  );
}
