// To parse this JSON data, do
//
//     final myCoursesModel = myCoursesModelFromJson(jsonString);

import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

MyCoursesModel myCoursesModelFromJson(String str) =>
    MyCoursesModel.fromJson(json.decode(str));

String myCoursesModelToJson(MyCoursesModel data) => json.encode(data.toJson());

class MyCoursesModel extends BaseResponse {
  bool success;
  List<MyCoursesData> myCoursesData;

  MyCoursesModel({
    required this.success,
    required this.myCoursesData,
    required super.error,
  });

  factory MyCoursesModel.fromJson(Map<String, dynamic> json) => MyCoursesModel(
        success: json["success"],
        myCoursesData: List<MyCoursesData>.from(json["data"].map((x) => MyCoursesData.fromJson(x))),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(myCoursesData.map((x) => x.toJson())),
      };
}

class MyCoursesData {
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
  int totalProgress;
  List<UserLessonProgress> userLessonProgress;
  NextUnfinishedLesson nextUnfinishedLesson;
  int finishedLessons;
  int finishedQuizzez;

  MyCoursesData({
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
    required this.totalProgress,
    required this.userLessonProgress,
    required this.nextUnfinishedLesson,
    required this.finishedLessons,
    required this.finishedQuizzez,
  });

  factory MyCoursesData.fromJson(Map<String, dynamic> json) => MyCoursesData(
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
        totalProgress: json["totalProgress"],
        userLessonProgress: List<UserLessonProgress>.from(
            json["userLessonProgress"]
                .map((x) => UserLessonProgress.fromJson(x))),
        nextUnfinishedLesson:
            NextUnfinishedLesson.fromJson(json["nextUnfinishedLesson"]),
        finishedLessons: json["finishedLessons"],
        finishedQuizzez: json["finishedQuizzez"],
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
        "totalProgress": totalProgress,
        "userLessonProgress":
            List<dynamic>.from(userLessonProgress.map((x) => x.toJson())),
        "nextUnfinishedLesson": nextUnfinishedLesson.toJson(),
        "finishedLessons": finishedLessons,
        "finishedQuizzez": finishedQuizzez,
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

class NextUnfinishedLesson {
  String id;
  String title;
  String? videoId;
  String? videoSrc;
  String description;
  int durationSeconds;
  String chapterId;
  String courseId;
  String? price;
  String? imageUrl;
  DateTime createdAt;
  DateTime updatedAt;
  List<dynamic> quizzes;

  NextUnfinishedLesson({
    required this.id,
    required this.title,
    required this.videoId,
    required this.videoSrc,
    required this.description,
    required this.durationSeconds,
    required this.chapterId,
    required this.courseId,
    required this.price,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.quizzes,
  });

  factory NextUnfinishedLesson.fromJson(Map<String, dynamic> json) =>
      NextUnfinishedLesson(
        id: json["id"],
        title: json["title"],
        videoId: json["videoId"],
        videoSrc: json["videoSrc"],
        description: json["description"],
        durationSeconds: json["durationSeconds"],
        chapterId: json["chapterId"],
        courseId: json["courseId"],
        price: json["price"],
        imageUrl: json["imageUrl"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        quizzes: List<dynamic>.from(json["quizzes"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "videoId": videoId,
        "videoSrc": videoSrc,
        "description": description,
        "durationSeconds": durationSeconds,
        "chapterId": chapterId,
        "courseId": courseId,
        "price": price,
        "imageUrl": imageUrl,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "quizzes": List<dynamic>.from(quizzes.map((x) => x)),
      };
}

class UserLessonProgress {
  String id;
  String lessonId;
  bool finished;
  int finishedDurationSeconds;

  UserLessonProgress({
    required this.id,
    required this.lessonId,
    required this.finished,
    required this.finishedDurationSeconds,
  });

  factory UserLessonProgress.fromJson(Map<String, dynamic> json) =>
      UserLessonProgress(
        id: json["id"],
        lessonId: json["lessonId"],
        finished: json["finished"],
        finishedDurationSeconds: json["finishedDurationSeconds"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "lessonId": lessonId,
        "finished": finished,
        "finishedDurationSeconds": finishedDurationSeconds,
      };
}
