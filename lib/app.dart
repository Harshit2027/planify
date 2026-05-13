import 'package:flutter/material.dart';
import 'package:planify/core/utils/app_navigator.dart';
import 'package:planify/data/repository/product_repository.dart';
import 'package:planify/presentation/pages/login_page.dart';
import 'package:planify/presentation/pages/product_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/presentation/bloc/login/login_bloc.dart';
import 'package:planify/presentation/bloc/product/product_bloc.dart';
import 'package:planify/app_routes.dart';
import 'package:planify/presentation/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouteGenerator.onGenerateRoute,
      navigatorKey: AppNavigator.navigatorKey,
      home: SplashPage(),
      /*home: FutureBuilder<bool>(
        future: AuthLocalDatasource.instance.hasSavedLogin(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          }
          if (snapshot.data ?? false) {
            return BlocProvider(
              create: (_) => ProductBloc(ProductRepository()),
              child: ProductPage(),
            );
          }
          return BlocProvider(
            create: (_) => LoginBloc(),
            child: LoginPage(),
          );
        },
      ),*/
    );
  }
}
