import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import '../../../domain/entities/forgot_pass_entity.dart';
import '../../../domain/usecases/forgot_pass_usecase.dart';

part 'forgot_pass_state.dart';

class ForgotPassCubit extends Cubit<ForgotPassState> {
  RequestResetPassUseCase requestResetPassUseCase;
  VerifyResetPassUseCase verifyResetPassUseCase;
  ConfirmResetPassUseCase confirmResetPassUseCase;

  ForgotPassCubit(
      {required this.requestResetPassUseCase,
      required this.verifyResetPassUseCase,
      required this.confirmResetPassUseCase})
      : super(ForgotPassInitial());

  void requestResetPass({required String email}) async {
    emit(RequestResetPassLoading());
    final requestOrFailure = await requestResetPassUseCase.call(email);
    requestOrFailure.fold(
      (failure) {
        emit(RequestResetPassError(failure: failure));
      },
      (request) {
        emit(RequestResetPassSuccess(forgotPasswordResponse: request));
      },
    );
  }

  void verifyResetPass({required String email, required String code}) async {
    emit(VerifyResetPassLoading());
    final verifyOrFailure = await verifyResetPassUseCase.call(email, code);
    verifyOrFailure.fold(
      (failure) {
        emit(VerifyResetPassError(failure: failure));
      },
      (verifyResetPass) {
        emit(VerifyResetPassSuccess(forgotPasswordResponse: verifyResetPass));
      },
    );
  }

  void confirmResetPass(
      {required String email,
      required String code,
      required String password}) async {
    emit(ConfirmResetPassLoading());
    final confirmOrFailure =
        await confirmResetPassUseCase.call(email, code, password);
    confirmOrFailure.fold(
      (failure) {
        emit(ConfirmResetPassError(failure: failure));
      },
      (confirmResetPass) {
        emit(ConfirmResetPassSuccess(forgotPasswordResponse: confirmResetPass));
      },
    );
  }
}
