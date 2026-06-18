import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import '../../../domain/entities/login_entity.dart';
import '../../../domain/usecases/login_usecase.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginUseCase loginUseCase;

  LoginCubit({required this.loginUseCase}) : super(LoginInitial());

  login({required String email, required String password}) async {
    emit(LoginLoadingState());
    final loginOrFailure = await loginUseCase.call(email, password);
    loginOrFailure.fold(
      (failure) {
        emit(LoginErrorState(failure: failure));
      },
      (login) {
        emit(LoginSuccessState(loginResponse: login));
      },
    );
  }
}
