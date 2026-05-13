import 'package:get_it/get_it.dart';
import 'package:planify/data/repository/auth_repository.dart';
import 'package:planify/data/repository/product_repository.dart';
import 'package:planify/presentation/bloc/product/product_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  //registerLazySingleton create only once,reused everywhere,memory efficient
  /// Repository
  getIt.registerLazySingleton<ProductRepository>(() => ProductRepository());

  //registerFactory new instance every time
  /// Bloc
  getIt.registerFactory<ProductBloc>(() => ProductBloc(getIt<ProductRepository>()));

  getIt.registerLazySingleton<AuthRepository>(() => AuthRepository());
}
