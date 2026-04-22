import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/datasource/local/product_local_datasource.dart';
import 'package:planify/presentation/providers/providers.dart';

Future<void> bootstrap(FutureOr Function() builder) async {
  return runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Future.wait([_configureFirebase() /* _configureDatabase()*/]);
      runApp(MultiBlocProvider(providers: AppProviders.providers, child: await builder()));
    },
    (error, stack) {
      debugPrint("Error in bootstrap===>$error");
    },
  );
}

Future<void> _configureDatabase() async {
  SqlHelper.helper.initializeDatabase();
}

Future<void> _configureFirebase() async {
  await FirebaseHelper.helper.initializeApp();
}
