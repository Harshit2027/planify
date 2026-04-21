part of 'register_bloc.dart';

abstract class RegisterEvent {}

class RegisterSubmitEvent extends RegisterEvent{
  final String email;
  final String password;

  RegisterSubmitEvent({
    required this.email,
    required this.password,
  });
}