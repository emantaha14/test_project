import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/domain/entities/edit_page_entity.dart';
import 'package:pop_course/features/home/domain/repositories/edit_profile_repo.dart';

import '../../../../core/helper/error_handler/failures.dart';

class ChangePasswordUseCase {
  final ChangePasswordRepo changePasswordRepo;

  ChangePasswordUseCase({required this.changePasswordRepo});

  Future<Either<Failure, ChangePassword>> call(
      String oldPass, String newPass) async {
    return await changePasswordRepo.changePassword(oldPass, newPass);
  }
}

class ChangeDataUseCase {
  final ChangeDataRepo changeDataRepo;

  ChangeDataUseCase({required this.changeDataRepo});

  Future<Either<Failure, ChangeData>> call(
      String fullName, String phoneNumber, String email) async {
    return await changeDataRepo.changeData(fullName, phoneNumber, email);
  }
}
