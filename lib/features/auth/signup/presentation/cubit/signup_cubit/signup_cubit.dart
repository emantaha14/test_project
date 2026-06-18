import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/domain/entities/signup_entity.dart';
import 'package:pop_course/features/auth/signup/domain/usecases/signup_usecase.dart';


part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupUseCase signupUseCase;

  SignupCubit({required this.signupUseCase}) : super(SignupInitial());

  signup(
      {required String fullName,
      required String email,
      required String phoneNumber,
      required String password}) async {
    emit(SignupLoadingState());
    final signupOrFailure =
        await signupUseCase.call(fullName, email, phoneNumber, password);
    signupOrFailure.fold(
      (failure) {
        emit(SignupErrorState(failure: failure));
      },
      (signup) {
        emit(SignupSuccessState(signupResponse: signup));
      },
    );
  }
}
