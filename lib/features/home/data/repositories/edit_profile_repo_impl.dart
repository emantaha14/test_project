import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/data/datasources/edit_page_datasource.dart';
import 'package:pop_course/features/home/domain/entities/edit_page_entity.dart';
import 'package:pop_course/features/home/domain/repositories/edit_profile_repo.dart';

import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class ChangePasswordRepoImpl implements ChangePasswordRepo {
  final ChangePasswordDataSource changePasswordDataSource;
  final NetworkInfo networkInfo;

  ChangePasswordRepoImpl(
      {required this.changePasswordDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, ChangePassword>> changePassword(
      String oldPass, String newPass) async {
    try {
      final response =
          await changePasswordDataSource.changePassword(oldPass, newPass);
      if (response.success == ApiInternalStatus.SUCCESS) {
        return Right(response);
      } else {
        return Left(Failure(
            response.errorCode!, response.error ?? ResponseMessage.DEFAULT));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}

class ChangeDataRepoImpl implements ChangeDataRepo {
  final ChangeDataDataSource changeDataDataSource;
  final NetworkInfo networkInfo;

  ChangeDataRepoImpl(
      {required this.changeDataDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, ChangeData>> changeData(
      String fullName, String phoneNumber, String email) async {
    if (await networkInfo.isConnected) {
      try {
        final response =
            await changeDataDataSource.changeData(fullName, phoneNumber, email);
        if (response.success == ApiInternalStatus.SUCCESS) {
          return Right(response);
        } else {
          return Left(Failure(
              response.errorCode!, response.error ?? ResponseMessage.DEFAULT));
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
