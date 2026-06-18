import 'package:pop_course/features/home/domain/entities/edit_page_entity.dart';

class ChangePasswordModel extends ChangePassword {
  ChangePasswordModel({required super.success, required super.error});

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) =>
      ChangePasswordModel(success: json["success"], error: json["error"] ?? '');

  Map<String, dynamic> toJson() => {"success": success, "error": error ?? ''};
}

class ChangeDataModel extends ChangeData {
  ChangeDataModel(
      {required super.success,
      required super.error,
      required super.requireVerify});

  factory ChangeDataModel.fromJson(Map<String, dynamic> json) =>
      ChangeDataModel(
          success: json["success"],
          error: json["error"] ?? '',
          requireVerify: json["requireVerify"]);

  Map<String, dynamic> toJson() => {
        "success": success,
        "error": error ?? '',
        "requireVerify": requireVerify
      };
}
