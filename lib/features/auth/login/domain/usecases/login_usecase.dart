import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';
import 'package:pop_course/features/auth/login/domain/repositories/login_repository.dart';

import '../../../../../core/helper/error_handler/failures.dart';

class LoginUseCase {
  final LoginRepository loginRepository;

  LoginUseCase({required this.loginRepository});

  Future<Either<Failure, Login>> call(String email, String password) async {
    return await loginRepository.login(email, password);
  }
}
