import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/login/data/data_sources/forgot_pass_datasource.dart';
import 'package:pop_course/features/auth/login/domain/entities/forgot_pass_entity.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/error_handler/failures.dart';
import '../../../../../core/helper/network/network_info.dart';
import '../../domain/repositories/forgot_pass_repo.dart';

class RequestResetPassRepoImpl implements RequestResetPassRepo {
  final RequestResetPassRemoteDataSource requestResetPassRemoteDataSources;
  final NetworkInfo networkInfo;

  RequestResetPassRepoImpl(
      {required this.requestResetPassRemoteDataSources,
      required this.networkInfo});

  @override
  Future<Either<Failure, ForgotPassword>> requestResetPass(String email) async {
    try {
      final response =
          await requestResetPassRemoteDataSources.requestResetPass(email);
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

class VerifyResetPassRepoImpl implements VerifyResetPassRepo {
  final VerifyResetPassRemoteDataSource verifyResetPassRemoteDataSource;
  final NetworkInfo networkInfo;

  VerifyResetPassRepoImpl(
      {required this.verifyResetPassRemoteDataSource,
      required this.networkInfo});

  @override
  Future<Either<Failure, ForgotPassword>> verifyResetPass(
      String email, String code) async {
    if (await networkInfo.isConnected) {
      try {
        final response =
            await verifyResetPassRemoteDataSource.verifyResetPass(email, code);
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

class ConfirmResetPassRepoImpl implements ConfirmResetPassRepo {
  final ConfirmResetPassDataSource confirmResetPassDataSource;
  final NetworkInfo networkInfo;

  ConfirmResetPassRepoImpl(
      {required this.confirmResetPassDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, ForgotPassword>> confirmResetPass(
      String email, String code, String password) async {
    if (await networkInfo.isConnected) {
      try {
        final response = await confirmResetPassDataSource.confirmResetPass(
            email, code, password);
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
