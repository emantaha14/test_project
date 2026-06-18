import 'package:dartz/dartz.dart';

import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/core/helper/network/network_info.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/resend_verify_email_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/verify_email_data_sources.dart';

import 'package:pop_course/features/auth/signup/domain/entities/verify_email_entity.dart';

import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../domain/repositories/verify_email_repo.dart';

class VerifyEmailRepoImpl implements VerifyEmailRepo {
  VerifyEmailDataSources verifyEmailDataSources;
  NetworkInfo networkInfo;

  VerifyEmailRepoImpl(
      {required this.verifyEmailDataSources, required this.networkInfo});

  @override
  Future<Either<Failure, VerifyEmail>> verifyEmail(String verifyCode) async {
    try {
      final response = await verifyEmailDataSources.verifyEmail(verifyCode);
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

class ResendVerifyRepoImpl implements ResendVerifyEmailRepo {
  ResendVerifyEmailDataSources resendVerifyEmailDataSources;
  NetworkInfo networkInfo;

  ResendVerifyRepoImpl(
      {required this.resendVerifyEmailDataSources, required this.networkInfo});

  @override
  Future<Either<Failure, ResendVerifyEmail>> resendVerifyEmail() async {
    if (await networkInfo.isConnected) {
      try {
        final response = await resendVerifyEmailDataSources.resendVerifyEmail();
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
