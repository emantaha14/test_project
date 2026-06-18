
import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

class SetFacultyModel extends BaseResponse{
  bool success;

  SetFacultyModel({
    required this.success, required super.error,
  });

  factory SetFacultyModel.fromJson(Map<String, dynamic> json) => SetFacultyModel(
    success: json["success"],
    error:  json['error']??''
  );

  Map<String, dynamic> toJson() => {
    "success": success,
     "error": error??''
  };
}
