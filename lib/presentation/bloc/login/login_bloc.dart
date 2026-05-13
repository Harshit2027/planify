import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/models/user_model.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';
import 'package:planify/data/repository/auth_repository.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;
  LoginBloc(this._authRepository): super(const LoginState()) {
    on<LoginSubmitEvent>(_onLoginSubmit);
  }

  Future<void> _onLoginSubmit(
    LoginSubmitEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.loading, message: null));
    try {
      await _authRepository.login(email: event.email, password: event.password);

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
