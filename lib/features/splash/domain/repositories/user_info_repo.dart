import 'package:dartz/dartz.dart';
import 'package:pop_course/features/splash/domain/entities/user_info_entitiy.dart';

import '../../../../core/helper/error_handler/failures.dart';

abstract class UserInfoRepo{
  Future<Either<Failure, UserInfo>> getUserInfo();
}