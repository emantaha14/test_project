import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

abstract class LoginRepository{
  Future<Either<Failure, Login>> login(String email, String password);
}