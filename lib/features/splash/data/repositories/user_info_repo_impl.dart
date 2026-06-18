import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/splash/data/data_sources/user_info_data_sources.dart';
import 'package:pop_course/features/splash/data/models/user_info_model.dart';
import 'package:pop_course/features/splash/domain/entities/user_info_entitiy.dart';
import 'package:pop_course/features/splash/domain/repositories/user_info_repo.dart';

import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/network/network_info.dart';

class UserInfoRepoImpl implements UserInfoRepo {
  UserInfoDataSources userInfoDataSources;
  NetworkInfo networkInfo;

  UserInfoRepoImpl(
      {required this.userInfoDataSources, required this.networkInfo});

  @override
  Future<Either<Failure, UserInfo>> getUserInfo() async {
    if (await networkInfo.isConnected) {
      try {
        final response = await userInfoDataSources.getUserInfo();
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
