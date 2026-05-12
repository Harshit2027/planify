import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:planify/data/repository/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(LoginState()) {
    on<LoginSubmitEvent>(_onLoginSubmit);
  }

  Future<void> _onLoginSubmit(
    LoginSubmitEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.loading, message: null));
    try {
      final credential = await authRepository.login(
        email: event.email,
        password: event.password,
      );
      final user = credential.user;
      if (user == null) {
        emit(
          state.copyWith(
            status: LoginStatus.error,
            message: 'Unable to login. Please try again.',
          ),
        );
        return;
      }

      await authRepository.saveUserLogin(user, event.email);

      emit(
        state.copyWith(
          status: LoginStatus.success,
          message: 'Login successful',
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          message: e.message ?? 'Invalid login credential',
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          message: 'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
