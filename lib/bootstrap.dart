import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/core/di/injection_container.dart';
import 'package:planify/data/datasource/local/app_prefs.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/data/repository/auth_repository.dart';
import 'package:planify/data/repository/product_repository.dart';
import 'package:planify/presentation/providers/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap(FutureOr Function() builder) async {
  return runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Future.wait([_configureFirebase() /* _configureDatabase()*/,_configureAppPref()]);
      await initDi();
      runApp(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider<AuthRepository>(
              create: (context) => sl<AuthRepository>(),
            ),
            RepositoryProvider<ProductRepository>(
              create: (context) => sl<ProductRepository>(),
            ),
          ],
          child: MultiBlocProvider(
            providers: AppProviders.providers,
            child: await builder(),
          ),
        ),
      );
    },
    (error, stack) {
      debugPrint("Error in bootstrap===>$error");
    },
  );
}

Future<void> _configureAppPref() async {
  final prefs = await SharedPreferences.getInstance();
  AppPrefs.init(prefs);
}

Future<void> _configureDatabase() async {
  SqlHelper.helper.initializeDatabase();
}

Future<void> _configureFirebase() async {
  await FirebaseHelper.helper.initializeApp();
}
