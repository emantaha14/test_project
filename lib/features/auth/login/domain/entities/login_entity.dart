class BaseResponse{
  int? errorCode;
  String? error;

  BaseResponse({

    this.errorCode,
    required this.error,
  });
}
class Login extends BaseResponse{
  bool success;
  String token;
  String id;
  String fullName;
  String email;
  String phoneNumber;
  String role;
  bool verified;
  dynamic facultyId;

  Login({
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

