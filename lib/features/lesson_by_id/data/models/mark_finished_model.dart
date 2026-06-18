import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

MarkFinishedModel markFinishedModelFromJson(String str) =>
    MarkFinishedModel.fromJson(json.decode(str));

String markFinishedModelToJson(MarkFinishedModel data) =>
    json.encode(data.toJson());

class MarkFinishedModel extends BaseResponse {
  bool success;

  MarkFinishedModel({
    required this.success,
    required super.error,
  });

  factory MarkFinishedModel.fromJson(Map<String, dynamic> json) =>
      MarkFinishedModel(
        success: json["success"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "error": error,
      };
}
