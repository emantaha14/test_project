import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class VerifyEmail extends BaseResponse{
  bool success;
  String token;
  String id;
  String fullName;
  String email;
  String phoneNumber;
  String role;
  bool verified;
  dynamic facultyId;

  VerifyEmail({
    required this.success,
    required this.token,
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.role,
    required this.verified,
    required this.facultyId, required super.error,
  });

}

class ResendVerifyEmail extends BaseResponse{
  bool success;

  ResendVerifyEmail({
    required this.success, required super.error,
  });

}

