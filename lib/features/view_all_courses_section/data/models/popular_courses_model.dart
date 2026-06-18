import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

PopularCoursesModel popularCoursesModelFromJson(String str) =>
    PopularCoursesModel.fromJson(json.decode(str));

String popularCoursesModelToJson(PopularCoursesModel data) =>
    json.encode(data.toJson());

class PopularCoursesModel extends BaseResponse {
  bool success;
  List<Datum> data;

  PopularCoursesModel({
    required this.success,
    required this.data,
    required super.error,
  });

  factory PopularCoursesModel.fromJson(Map<String, dynamic> json) =>
      PopularCoursesModel(
        success: json["success"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        error: '',
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String id;
  String name;
  String description;
  String fullPrice;
  String imageUrl;
  int lessonsNum;
  int quizesNumber;
  bool fullyOwned;
  bool partiallyOwned;
  Instructor instructor;
  ActiveDiscount? activeDiscount;

  Datum({
    required this.id,
    required this.name,
    required this.description,
    required this.fullPrice,
    required this.imageUrl,
    required this.lessonsNum,
    required this.quizesNumber,
    required this.fullyOwned,
    required this.partiallyOwned,
    required this.instructor,
    this.activeDiscount,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        fullPrice: json["fullPrice"],
        imageUrl: json["imageUrl"],
        lessonsNum: json["lessonsNum"],
        quizesNumber: json["quizesNumber"],
        fullyOwned: json["fullyOwned"],
        partiallyOwned: json["partiallyOwned"],
        instructor: Instructor.fromJson(json["instructor"]),
        activeDiscount: json["activeDiscount"] == null
            ? null
            : ActiveDiscount.fromJson(json["activeDiscount"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "fullPrice": fullPrice,
        "imageUrl": imageUrl,
        "lessonsNum": lessonsNum,
        "quizesNumber": quizesNumber,
        "fullyOwned": fullyOwned,
        "partiallyOwned": partiallyOwned,
        "instructor": instructor.toJson(),
        "activeDiscount": activeDiscount?.toJson(),
      };
}

class ActiveDiscount {
  String? type;
  String? value;
  dynamic name;
  dynamic description;
  bool? isActive;
  String? newPrice;
  DateTime? startDate;
  DateTime? endDate;

  ActiveDiscount({
    this.type,
    this.value,
    this.name,
    this.description,
    this.isActive,
    this.newPrice,
    this.startDate,
    this.endDate,
  });

  factory ActiveDiscount.fromJson(Map<String, dynamic> json) => ActiveDiscount(
        type: json["type"],
        value: json["value"],
        name: json["name"],
        description: json["description"],
        isActive: json["isActive"],
        newPrice: json["newPrice"],
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "value": value,
        "name": name,
        "description": description,
        "isActive": isActive,
        "newPrice": newPrice,
        "startDate": startDate?.toIso8601String(),
        "endDate": endDate?.toIso8601String(),
      };
}

class Instructor {
  String id;
  String fullName;
  String imageUrl;
  String role;
  String brief;

  Instructor({
    required this.id,
    required this.fullName,
    required this.imageUrl,
    required this.role,
    required this.brief,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) => Instructor(
        id: json["id"],
        fullName: json["fullName"],
        imageUrl: json["imageUrl"],
        role: json["role"],
        brief: json["brief"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "fullName": fullName,
        "imageUrl": imageUrl,
        "role": role,
        "brief": brief,
      };
}
