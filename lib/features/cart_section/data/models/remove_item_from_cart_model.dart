import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

RemoveItemFromCartModel removeItemFromCartModelFromJson(String str) =>
    RemoveItemFromCartModel.fromJson(json.decode(str));

String removeItemFromCartModelToJson(RemoveItemFromCartModel data) =>
    json.encode(data.toJson());

class RemoveItemFromCartModel extends BaseResponse {
  bool success;

  RemoveItemFromCartModel({
    required this.success,
    required super.error,
  });

  factory RemoveItemFromCartModel.fromJson(Map<String, dynamic> json) =>
      RemoveItemFromCartModel(
        success: json["success"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "error": error,
      };
}
