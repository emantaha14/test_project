part of 'verify_email_cubit.dart';

@immutable
sealed class VerifyEmailState {}

final class VerifyEmailInitial extends VerifyEmailState {}

final class VerifyEmailSuccess extends VerifyEmailState {
  final VerifyEmail verifyEmail;

  VerifyEmailSuccess({required this.verifyEmail});
}

final class VerifyEmailError extends VerifyEmailState {
  final Failure failure;

  VerifyEmailError({required this.failure});
}

final class ResendVerifyEmailError extends VerifyEmailState{
  final Failure failure;
  ResendVerifyEmailError({required this.failure});
}

final class VerifyEmailLoading extends VerifyEmailState {}

class ResendVerifyEmailSuccess extends VerifyEmailState {
  final ResendVerifyEmail resendVerifyEmail;

  ResendVerifyEmailSuccess({required this.resendVerifyEmail});
}
