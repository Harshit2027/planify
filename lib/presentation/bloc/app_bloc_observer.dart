import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter/foundation.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);

    debugPrint('EVENT => ${bloc.runtimeType} | $event');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);

    debugPrint('CHANGE => ${bloc.runtimeType} | $change');
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);

    debugPrint('TRANSITION => ${bloc.runtimeType} | $transition');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    debugPrint('ERROR => ${bloc.runtimeType} | $error');

    super.onError(bloc, error, stackTrace);
  }
}
