import 'package:flutter/material.dart';
import 'package:planify/presentation/pages/login_page.dart';
import 'package:planify/presentation/pages/product_page.dart';
import 'package:planify/presentation/routes/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, onGenerateRoute: AppRouteGenerator.onGenerateRoute, initialRoute: ProductPage.routeName);
  }
}
