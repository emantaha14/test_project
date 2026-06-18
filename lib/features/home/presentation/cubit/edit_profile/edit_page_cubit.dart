import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/home/domain/entities/edit_page_entity.dart';

import '../../../../../core/helper/error_handler/failures.dart';
import '../../../domain/usecases/edit_profile_usecase.dart';

part 'edit_page_state.dart';

class EditProfileCubit extends Cubit<EditPageState> {
  ChangePasswordUseCase changePasswordUseCase;
  ChangeDataUseCase changeDataUseCase;

  EditProfileCubit(
      {required this.changePasswordUseCase, required this.changeDataUseCase})
      : super(EditPageInitial());

  void changePassword(
      {required String oldPass, required String newPass}) async {
    emit(ChangePasswordLoadingState());
    final changePassOrFailure =
        await changePasswordUseCase.call(oldPass, newPass);
    changePassOrFailure.fold(
      (failure) {
        emit(ChangePasswordError(failure: failure));
      },
      (changePass) {
        emit(ChangePasswordSuccess(changePasswordResponse: changePass));
      },
    );
  }

  void changeData(
      {String? fullName, String? phoneNumber, String? email}) async {
    emit(ChangeDataLoadingState());
    final changeDataOrFailure = await changeDataUseCase.call(
        fullName ?? UserInformation().fullName!,
        phoneNumber ?? UserInformation().phoneNumber!,
        email ?? UserInformation().email!);
    changeDataOrFailure.fold(
      (failure) {
        emit(ChangeDataError(failure: failure));
      },
      (changePass) {
        emit(ChangeDataSuccess(changeDataResponse: changePass));
      },
    );
  }
}
