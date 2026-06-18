import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/constants.dart';

import '../../../../../../core/helper/error_handler/failures.dart';
import '../../../domain/entities/verify_email_entity.dart';
import '../../../domain/usecases/verify_email_usecase.dart';

part 'verify_email_state.dart';

class VerifyEmailCubit extends Cubit<VerifyEmailState> {
  VerifyEmailUseCase verifyEmailUseCase;
  ResendVerifyEmailUseCase resendVerifyEmailUseCase;

  VerifyEmailCubit(
      {required this.verifyEmailUseCase,
      required this.resendVerifyEmailUseCase})
      : super(VerifyEmailInitial());

  void verifyEmail({required String verifyCode}) async {
    emit(VerifyEmailLoading());
    final verifyOrFailure = await verifyEmailUseCase.call(verifyCode);
    verifyOrFailure.fold(
      (failure) {
         emit(VerifyEmailError(failure:failure));
      },
      (verifyEmail) {
        emit(VerifyEmailSuccess(verifyEmail: verifyEmail));
      },
    );
  }

  void resendVerifyEmail() async {
    emit(VerifyEmailLoading());
    final verifyOrFailure = await resendVerifyEmailUseCase.call();
    verifyOrFailure.fold(
      (failure) {
         emit(ResendVerifyEmailError(failure:failure));
      },
      (verifyEmail) {
        emit(ResendVerifyEmailSuccess(resendVerifyEmail: verifyEmail));
      },
    );
  }
}
