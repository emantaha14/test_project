import 'package:dartz/dartz.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/verify_email_repo.dart';

import '../../../../../core/helper/error_handler/failures.dart';
import '../entities/verify_email_entity.dart';

class VerifyEmailUseCase {
  VerifyEmailRepo verifyEmailRepo;

  VerifyEmailUseCase({required this.verifyEmailRepo});

  Future<Either<Failure, VerifyEmail>> call(String verifyCode) async {
    return await verifyEmailRepo.verifyEmail(verifyCode);
  }
}

class ResendVerifyEmailUseCase{
  ResendVerifyEmailRepo resendVerifyEmailRepo;
  ResendVerifyEmailUseCase({required this.resendVerifyEmailRepo});

  Future<Either<Failure, ResendVerifyEmail>> call()async{
    return await resendVerifyEmailRepo.resendVerifyEmail();
  }
}
