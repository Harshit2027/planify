import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:planify/data/repository/auth_repository.dart';

part 'register_event.dart';

part 'register_state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthRepository authRepository;

  RegisterBloc({required this.authRepository}) : super(RegisterState()) {
    on<RegisterSubmitEvent>(_onRegisterSubmit);
  }

  Future<void> _onRegisterSubmit(
    RegisterSubmitEvent event,
    Emitter<RegisterState> emit,
  ) async {
    emit(state.copyWith(status: RegisterStatus.loading, message: null));
    try {
      final credential = await authRepository.login(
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

      await authRepository.saveUserLogin(user, event.email);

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
