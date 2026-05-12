import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'dependency.config.dart';

class Dependency {
  Dependency._private(this._getIt);

  factory Dependency.createInstance([GetIt? instance]) {
    return Dependency._private(instance ?? GetIt.asNewInstance());
  }

  static Dependency get instance => _instance ??= Dependency.createInstance();
  static Dependency? _instance;

  final GetIt _getIt;

  Future<void> init() async {
    await _initDependencies(_getIt);
  }

  T get<T extends Object>() => _getIt<T>();
}

@InjectableInit(initializerName: r'$initDependencies', asExtension: false)
FutureOr<GetIt> _initDependencies(GetIt instance) => $initDependencies(instance);
