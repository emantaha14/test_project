import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

AllCoursesModel allCoursesModelFromJson(String str) =>
    AllCoursesModel.fromJson(json.decode(str));

String allCoursesModelToJson(AllCoursesModel data) =>
    json.encode(data.toJson());

class AllCoursesModel extends BaseResponse {
  bool success;
  List<Datum> data;
  int pageCount;
  int totalCount;
  int currentPage;

  AllCoursesModel({
    required this.success,
    required this.data,
    required this.pageCount,
    required this.totalCount,
    required this.currentPage,
    required super.error,
  });

  factory AllCoursesModel.fromJson(Map<String, dynamic> json) =>
      AllCoursesModel(
        success: json["success"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        pageCount: json["pageCount"],
        totalCount: json["totalCount"],
        currentPage: json["currentPage"],
        error: '',
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "pageCount": pageCount,
        "totalCount": totalCount,
        "currentPage": currentPage,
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
