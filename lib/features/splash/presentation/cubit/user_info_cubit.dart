import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/presentation/cubit/all_colleges_cubit/all_colleges_cubit.dart';
import 'package:pop_course/features/splash/data/models/user_info_model.dart';

import '../../domain/entities/user_info_entitiy.dart';
import '../../domain/usecases/user_info_usecase.dart';

part 'user_info_state.dart';

class UserInfoCubit extends Cubit<UserInfoState> {
  UserInfoUseCase userInfoUseCase;

  UserInfoCubit({required this.userInfoUseCase}) : super(UserInfoInitial());

  void getUserInfo() async {
    emit(UserInfoLoading());
    final userInfoOrFailure = await userInfoUseCase.call();
    userInfoOrFailure.fold(
      (failure) {
        emit(UserInfoError(failure: failure));
      },
      (userInfo) {
        emit(UserInfoSuccess(userInfo: userInfo));
      },
    );
  }
}
