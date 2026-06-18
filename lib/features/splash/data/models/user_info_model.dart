import 'package:pop_course/features/splash/domain/entities/user_info_entitiy.dart';

class UserInfoModel extends UserInfo {
  UserInfoModel(
      {required super.success,
      required super.id,
      required super.fullName,
      required super.email,
      required super.phoneNumber,
      required super.role,
      required super.verified,
      required super.facultyId,
      required super.error});

  factory UserInfoModel.fromJson(Map<String, dynamic> json) => UserInfoModel(
      success: json["success"],
      id: json["id"],
      fullName: json["fullName"],
      email: json["email"],
      phoneNumber: json["phoneNumber"],
      role: json["role"],
      verified: json["verified"],
      facultyId: json["facultyId"],
      error: json["error"] ?? '');

  Map<String, dynamic> toJson() => {
        "success": success,
        "id": id,
        "fullName": fullName,
        "email": email,
        "phoneNumber": phoneNumber,
        "role": role,
        "verified": verified,
        "facultyId": facultyId,
        "error": error,
      };
}
