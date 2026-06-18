
import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/login/data/data_sources/login_data_sources.dart';
import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';
import 'package:pop_course/features/auth/login/domain/repositories/login_repository.dart';

import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class LoginRepoImpl implements LoginRepository {
  final LoginRemoteDataSources loginRemoteDataSources;

  LoginRepoImpl({required this.loginRemoteDataSources});

  @override
  Future<Either<Failure, Login>> login(String email, String password) async {
    try {
      final response = await loginRemoteDataSources.login(email, password);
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
