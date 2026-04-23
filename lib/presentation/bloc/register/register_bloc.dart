import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:planify/data/datasource/local/auth_local_datasource.dart';
import 'package:planify/data/models/user_model.dart';
import 'package:planify/data/datasource/remote/product_remote_datasource.dart';

part 'register_event.dart';

part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc(super.initialState) {
    on<RegisterSubmitEvent>(_onRegisterSubmit);
  }

  Future<void> _onRegisterSubmit(
    RegisterSubmitEvent event,
    Emitter<RegisterState> emit,
  ) async {
    emit(state.copyWith(status: RegisterStatus.loading, message: null));
    try {
      final credential = await FirebaseHelper.helper.register(
        email: event.email,
        password: event.password,
      );

      final user = credential.user;
      if (user == null) {
        emit(
          state.copyWith(
            status: RegisterStatus.error,
            message: 'Unable to register. Please try again.',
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
          status: RegisterStatus.success,
          message: 'Register successful',
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          message: e.message ?? 'Unable to register user',
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          message: 'Something went wrong. Please try again.',
        ),
      );
    }
  }
}
