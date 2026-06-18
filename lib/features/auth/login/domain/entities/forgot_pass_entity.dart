import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class ForgotPassword extends BaseResponse {
  bool success;

  ForgotPassword({
    required this.success,
    required super.error,
  });
}
