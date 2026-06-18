import '../../../login/domain/entities/login_entity.dart';

class Signup extends BaseResponse{
  bool success;
  String token;
  String id;
  String fullName;
  String email;
  String phoneNumber;
  String role;
  bool verified;
  dynamic facultyId;

  Signup({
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


