import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class LoginModel extends Login {
  LoginModel(
      {required super.success,
      required super.token,
      required super.id,
      required super.fullName,
      required super.email,
      required super.phoneNumber,
      required super.role,
      required super.verified,
      required super.facultyId, required super.error});


  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
      success: json["success"],
      token: json["token"],
      id: json["id"],
      fullName: json["fullName"],
      email: json["email"],
      phoneNumber: json["phoneNumber"],
      role: json["role"],
      verified: json["verified"],
      facultyId: json["facultyId"],
      error: json['error']??'',
  );

  Map<String, dynamic> toJson() => {
      "success": success,
      "token": token,
      "id": id,
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "role": role,
      "verified": verified,
      "facultyId": facultyId,
      "error" : error??'',
  };
}
