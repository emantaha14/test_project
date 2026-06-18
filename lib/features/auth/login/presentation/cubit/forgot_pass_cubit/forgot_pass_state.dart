part of 'forgot_pass_cubit.dart';

@immutable
sealed class ForgotPassState {}

final class ForgotPassInitial extends ForgotPassState {}

final class RequestResetPassError extends ForgotPassState {
  final Failure failure;

  RequestResetPassError({required this.failure});
}

final class RequestResetPassSuccess extends ForgotPassState {
  final ForgotPassword forgotPasswordResponse;

  RequestResetPassSuccess({required this.forgotPasswordResponse});
}

final class RequestResetPassLoading extends ForgotPassState {}

final class VerifyResetPassError extends ForgotPassState {
  final Failure failure;

  VerifyResetPassError({required this.failure});
}

final class VerifyResetPassSuccess extends ForgotPassState {
  final ForgotPassword forgotPasswordResponse;

  VerifyResetPassSuccess({required this.forgotPasswordResponse});
}

final class VerifyResetPassLoading extends ForgotPassState {}

final class ConfirmResetPassError extends ForgotPassState {
  final Failure failure;

  ConfirmResetPassError({required this.failure});
}

final class ConfirmResetPassSuccess extends ForgotPassState {
  final ForgotPassword forgotPasswordResponse;

  ConfirmResetPassSuccess({required this.forgotPasswordResponse});
}

final class ConfirmResetPassLoading extends ForgotPassState {}
