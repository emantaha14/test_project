part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

class LoginSuccessState extends LoginState {
  final Login loginResponse;

  LoginSuccessState({required this.loginResponse});
}

class LoginErrorState extends LoginState {
  final Failure failure;

  LoginErrorState({required this.failure});
}

class LoginLoadingState extends LoginState {}
