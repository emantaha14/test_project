import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/login/domain/entities/forgot_pass_entity.dart';
import 'package:pop_course/features/auth/login/domain/repositories/forgot_pass_repo.dart';

import '../../../../../core/helper/error_handler/failures.dart';

class RequestResetPassUseCase {
  final RequestResetPassRepo requestResetPassRepo;

  RequestResetPassUseCase({required this.requestResetPassRepo});

  Future<Either<Failure, ForgotPassword>> call(String email) async {
    return await requestResetPassRepo.requestResetPass(email);
  }
}

class VerifyResetPassUseCase {
  final VerifyResetPassRepo verifyResetPassRepo;

  VerifyResetPassUseCase({required this.verifyResetPassRepo});

  Future<Either<Failure, ForgotPassword>> call(
      String email, String code) async {
    return await verifyResetPassRepo.verifyResetPass(email, code);
  }
}

class ConfirmResetPassUseCase {
  final ConfirmResetPassRepo confirmResetPassRepo;

  ConfirmResetPassUseCase({required this.confirmResetPassRepo});

  Future<Either<Failure, ForgotPassword>> call(
      String email, String code, String password) async {
    return await confirmResetPassRepo.confirmResetPass(email, code, password);
  }
}
