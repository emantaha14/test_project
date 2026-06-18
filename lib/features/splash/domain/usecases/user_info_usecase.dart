import 'package:dartz/dartz.dart';
import 'package:pop_course/features/splash/domain/entities/user_info_entitiy.dart';
import 'package:pop_course/features/splash/domain/repositories/user_info_repo.dart';

import '../../../../core/helper/error_handler/failures.dart';

class UserInfoUseCase {
  UserInfoRepo userInfoRepo;

  UserInfoUseCase({required this.userInfoRepo});

  Future<Either<Failure, UserInfo>> call() async {
    return await userInfoRepo.getUserInfo();
  }
}
