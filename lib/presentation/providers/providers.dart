import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/presentation/cubit/theme_cubit.dart';

class AppProviders {
  static List<BlocProvider> providers = [BlocProvider(create: (context) => ThemeCubit(ThemeState(themeMode: .light)))];
}
