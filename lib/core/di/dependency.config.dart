// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:planify/core/di/register_module.dart' as _i146;
import 'package:planify/data/datasource/local/app_prefs.dart' as _i590;
import 'package:planify/data/datasource/local/auth_local_datasource.dart'
    as _i31;
import 'package:planify/data/datasource/local/product_local_datasource.dart'
    as _i407;
import 'package:planify/data/datasource/remote/product_remote_datasource.dart'
    as _i653;
import 'package:planify/data/repository/auth_repository.dart' as _i959;
import 'package:planify/data/repository/product_repository.dart' as _i923;
import 'package:planify/presentation/bloc/login/login_bloc.dart' as _i56;
import 'package:planify/presentation/bloc/product/product_bloc.dart' as _i828;
import 'package:planify/presentation/bloc/register/register_bloc.dart' as _i984;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initDependencies(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final registerModule = _$RegisterModule();
  await gh.lazySingletonAsync<_i460.SharedPreferences>(
    () => registerModule.prefs,
    preResolve: true,
  );
  gh.lazySingleton<_i407.SqlHelper>(() => _i407.SqlHelper());
  gh.lazySingleton<_i653.FirebaseHelper>(() => _i653.FirebaseHelper());
  gh.lazySingleton<_i923.ProductRepository>(
    () => _i923.ProductRepositoryImpl(sqlHelper: gh<_i407.SqlHelper>()),
  );
  gh.lazySingleton<_i590.AppPrefs>(
    () => _i590.AppPrefs(gh<_i460.SharedPreferences>()),
  );
  gh.factory<_i828.ProductBloc>(
    () => _i828.ProductBloc(productRepository: gh<_i923.ProductRepository>()),
  );
  gh.lazySingleton<_i31.AuthLocalDatasource>(
    () => _i31.AuthLocalDatasource(gh<_i590.AppPrefs>()),
  );
  gh.lazySingleton<_i959.AuthRepository>(
    () => _i959.AuthRepositoryImpl(
      firebaseHelper: gh<_i653.FirebaseHelper>(),
      authLocalDatasource: gh<_i31.AuthLocalDatasource>(),
    ),
  );
  gh.factory<_i56.LoginBloc>(
    () => _i56.LoginBloc(authRepository: gh<_i959.AuthRepository>()),
  );
  gh.factory<_i984.RegisterBloc>(
    () => _i984.RegisterBloc(authRepository: gh<_i959.AuthRepository>()),
  );
  return getIt;
}

class _$RegisterModule extends _i146.RegisterModule {}
