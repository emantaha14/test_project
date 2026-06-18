import 'package:pop_course/features/auth/login/domain/entities/forgot_pass_entity.dart';

class ForgotPasswordModel extends ForgotPassword {
  ForgotPasswordModel({required super.success, required super.error});

  factory ForgotPasswordModel.fromJson(Map<String, dynamic> json) =>
      ForgotPasswordModel(success: json["success"], error: json["error"] ?? '');

  Map<String, dynamic> toJson() => {
        "success": success,
        "error": error ?? '',
      };
}
