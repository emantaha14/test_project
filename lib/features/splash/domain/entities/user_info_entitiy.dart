import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class UserInfo  extends BaseResponse{
  bool success;
  String id;
  String fullName;
  String email;
  String phoneNumber;
  String role;
  bool verified;
  String facultyId;

  UserInfo({
    required this.success,
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.role,
    required this.verified,
    required this.facultyId, required super.error,
  });

}
