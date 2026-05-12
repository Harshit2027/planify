import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/core/di/dependency.dart';
import 'package:planify/presentation/bloc/login/login_bloc.dart';
import 'package:planify/presentation/bloc/product/product_bloc.dart';
import 'package:planify/presentation/bloc/register/register_bloc.dart';
import 'package:planify/presentation/pages/login_page.dart';
import 'package:planify/presentation/pages/product_page.dart';
import 'package:planify/presentation/pages/register_page.dart';

class AppRouteGenerator {
  AppRouteGenerator();

  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case LoginPage.routeName:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => Dependency.instance.get<LoginBloc>(),
            child: LoginPage(),
          ),
          settings: settings,
        );
      case RegisterPage.routeName:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => Dependency.instance.get<RegisterBloc>(),
            child: RegisterPage(),
          ),
          settings: settings,
        );
      case ProductPage.routeName:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => Dependency.instance.get<ProductBloc>(),
            child: ProductPage(),
          ),
          settings: settings,
        );

      default:
        return null;
    }
  }
}
