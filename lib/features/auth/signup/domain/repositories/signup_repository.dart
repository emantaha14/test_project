import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/signup/domain/entities/signup_entity.dart';

import '../../../../../core/helper/error_handler/failures.dart';

abstract class SignupRepository{
  Future<Either<Failure, Signup>> signup(String fullName, String email, String phoneNumber, String password);
}