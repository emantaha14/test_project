import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/signup_data_sources.dart';
import 'package:pop_course/features/auth/signup/domain/entities/signup_entity.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/signup_repository.dart';

import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class SignupRepoImpl implements SignupRepository {
  final SignupDataRemoteSources signupDataRemoteSources;
  final NetworkInfo networkInfo;

  SignupRepoImpl(
      {required this.signupDataRemoteSources, required this.networkInfo});

  @override
  Future<Either<Failure, Signup>> signup(String fullName, String email,
      String phoneNumber, String password) async {
    try {
      final response = await signupDataRemoteSources.signup(
          fullName, email, phoneNumber, password);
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
