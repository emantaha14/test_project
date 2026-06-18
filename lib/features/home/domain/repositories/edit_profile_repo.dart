import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/home/domain/entities/edit_page_entity.dart';

abstract class ChangePasswordRepo {
  Future<Either<Failure, ChangePassword>> changePassword(
      String oldPass, String newPass);
}

abstract class ChangeDataRepo {
  Future<Either<Failure, ChangeData>> changeData(
      String fullName, String phoneNumber, String email);
}
