import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/signup/domain/entities/signup_entity.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/signup_repository.dart';

import '../../../../../core/helper/error_handler/failures.dart';

class SignupUseCase {
  final SignupRepository signupRepository;

  SignupUseCase({required this.signupRepository});

  Future<Either<Failure, Signup>> call(String fullName, String email, String phoneNumber, String password)async {
    return await signupRepository.signup(fullName, email, phoneNumber,password);
  }
}
