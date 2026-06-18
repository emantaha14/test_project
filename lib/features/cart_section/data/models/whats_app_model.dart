import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

WhatsAppModel whatsAppModelFromJson(String str) =>
    WhatsAppModel.fromJson(json.decode(str));

String whatsAppModelToJson(WhatsAppModel data) => json.encode(data.toJson());

class WhatsAppModel extends BaseResponse {
  bool? success;
  Data? data;

  WhatsAppModel({
    this.success,
    this.data,
    required super.error,
  });

  factory WhatsAppModel.fromJson(Map<String, dynamic> json) => WhatsAppModel(
        success: json["success"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
      };
}

class Data {
  String? id;
  String? whatsappContactNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.whatsappContactNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        whatsappContactNumber: json["whatsappContactNumber"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "whatsappContactNumber": whatsappContactNumber,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
