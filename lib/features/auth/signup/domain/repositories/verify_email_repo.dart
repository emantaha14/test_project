import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/domain/entities/verify_email_entity.dart';

abstract class VerifyEmailRepo{
  Future<Either<Failure, VerifyEmail>> verifyEmail(String verifyCode);
}

abstract class ResendVerifyEmailRepo{
  Future<Either<Failure, ResendVerifyEmail>> resendVerifyEmail();
}