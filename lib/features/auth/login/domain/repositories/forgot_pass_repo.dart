import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/login/domain/entities/forgot_pass_entity.dart';

import '../../../../../core/helper/error_handler/failures.dart';

abstract class RequestResetPassRepo {
  Future<Either<Failure, ForgotPassword>> requestResetPass(String email);
}

abstract class VerifyResetPassRepo {
  Future<Either<Failure, ForgotPassword>> verifyResetPass(
      String email, String code);
}


abstract class ConfirmResetPassRepo{
  Future<Either<Failure, ForgotPassword>> confirmResetPass(
      String email, String code, String password);
}