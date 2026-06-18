import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

AllCoursesSearchModel allCoursesSearchModelFromJson(String str) =>
    AllCoursesSearchModel.fromJson(json.decode(str));

String allCoursesSearchModelToJson(AllCoursesSearchModel data) =>
    json.encode(data.toJson());

class AllCoursesSearchModel extends BaseResponse {
  bool success;
  List<AllCoursesSearchData> allCoursesSearchData;
  int pageCount;
  int totalCount;
  int currentPage;

  AllCoursesSearchModel({
    required this.success,
    required this.allCoursesSearchData,
    required this.pageCount,
    required this.totalCount,
    required this.currentPage,
    required super.error,
  });

  factory AllCoursesSearchModel.fromJson(Map<String, dynamic> json) =>
      AllCoursesSearchModel(
        success: json["success"],
        allCoursesSearchData: List<AllCoursesSearchData>.from(
            json["data"].map((x) => AllCoursesSearchData.fromJson(x))),
        pageCount: json["pageCount"],
        totalCount: json["totalCount"],
        currentPage: json["currentPage"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(allCoursesSearchData.map((x) => x.toJson())),
        "pageCount": pageCount,
        "totalCount": totalCount,
        "currentPage": currentPage,
        "error": error,
      };
}

class AllCoursesSearchData {
  String id;
  String name;
  String description;
  String fullPrice;
  String imageUrl;
  int lessonsNum;
  int quizesNumber;
  bool fullyOwned;
  bool partiallyOwned;
  AllCoursesSearchInstructor instructor;

  AllCoursesSearchData({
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

  factory AllCoursesSearchData.fromJson(Map<String, dynamic> json) =>
      AllCoursesSearchData(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        fullPrice: json["fullPrice"],
        imageUrl: json["imageUrl"],
        lessonsNum: json["lessonsNum"],
        quizesNumber: json["quizesNumber"],
        fullyOwned: json["fullyOwned"],
        partiallyOwned: json["partiallyOwned"],
        instructor: AllCoursesSearchInstructor.fromJson(json["instructor"]),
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

class AllCoursesSearchInstructor {
  String id;
  String fullName;
  String imageUrl;
  String role;
  String brief;

  AllCoursesSearchInstructor({
    required this.id,
    required this.fullName,
    required this.imageUrl,
    required this.role,
    required this.brief,
  });

  factory AllCoursesSearchInstructor.fromJson(Map<String, dynamic> json) =>
      AllCoursesSearchInstructor(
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
