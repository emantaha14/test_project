import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class ChangePassword extends BaseResponse {
  bool success;

  ChangePassword({
    required this.success,
    required super.error,
  });
}

class ChangeData extends BaseResponse {
  bool success;
  bool requireVerify;

  ChangeData({
    required this.success,
    required this.requireVerify,
    required super.error,
  });
}
