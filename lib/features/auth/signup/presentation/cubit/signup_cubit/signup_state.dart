part of 'signup_cubit.dart';

@immutable
sealed class SignupState {}

final class SignupInitial extends SignupState {}

class SignupSuccessState extends SignupState{
  final Signup signupResponse;
  SignupSuccessState({required this.signupResponse});
}

class SignupErrorState extends SignupState{
  final Failure failure;
  SignupErrorState({required this.failure});
}

class SignupLoadingState extends SignupState{}
