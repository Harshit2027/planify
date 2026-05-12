import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/core/di/dependency.dart';
import 'package:planify/firebase_options.dart';
import 'package:planify/presentation/providers/providers.dart';

Future<void> bootstrap(FutureOr Function() builder) async {
  return runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await Dependency.instance.init();
      runApp(
        MultiBlocProvider(
          providers: AppProviders.providers,
          child: await builder(),
        ),
      );
    },
    (error, stack) {
      debugPrint("Error in bootstrap===>$error");
    },
  );
}
