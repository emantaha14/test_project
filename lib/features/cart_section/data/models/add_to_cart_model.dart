import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

AddToCartModel addToCartModelFromJson(String str) =>
    AddToCartModel.fromJson(json.decode(str));

String addToCartModelToJson(AddToCartModel data) => json.encode(data.toJson());

class AddToCartModel extends BaseResponse {
  bool success;

  AddToCartModel({
    required this.success,
    required super.error,
  });

  factory AddToCartModel.fromJson(Map<String, dynamic> json) => AddToCartModel(
        success: json["success"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "error": error,
      };
}
