import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/models/user_model.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(super.initialState) {
    on<LoginSubmitEvent>(_onLoginSubmit);
  }

  Future<void> _onLoginSubmit(
    LoginSubmitEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.loading, message: null));
    try {
      final credential = await FirebaseHelper.helper.login(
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

      final token = await user.getIdToken() ?? '';
      await AuthLocalDatasource.instance.saveLoginCredential(
        UserModel(
          uid: user.uid,
          email: user.email ?? event.email,
          token: token,
        ),
      );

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
