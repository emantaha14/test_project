import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

FullCourseByIdModel fullCoursesByIdModelFromJson(String str) =>
    FullCourseByIdModel.fromJson(json.decode(str));

String fullCoursesByIdModelToJson(FullCourseByIdModel data) =>
    json.encode(data.toJson());

class FullCourseByIdModel extends BaseResponse {
  bool success;
  Data data;

  FullCourseByIdModel({
    required this.success,
    required this.data,
    required super.error,
  });

  factory FullCourseByIdModel.fromJson(Map<String, dynamic> json) =>
      FullCourseByIdModel(
        success: json["success"],
        data: Data.fromJson(json["data"]),
        error: json['error'],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
      };
}

class Data {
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
  int? enrollmentsCount;
  int fullProgress;
  int durationSeconds;
  List<PricingOption>? pricingOptions;
  List<Chapter> chapters;
  List<dynamic> userLessonProgress;

  Data({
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
    this.enrollmentsCount,
    required this.fullProgress,
    required this.durationSeconds,
    this.pricingOptions,
    required this.chapters,
    required this.userLessonProgress,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
        enrollmentsCount: json["enrollmentsCount"] ?? 0,
        fullProgress: json["fullProgress"],
        durationSeconds: json["durationSeconds"],
        pricingOptions: json["pricingOptions"] == null
            ? []
            : List<PricingOption>.from(
                json["pricingOptions"]!.map((x) => PricingOption.fromJson(x))),
        chapters: List<Chapter>.from(
            json["chapters"].map((x) => Chapter.fromJson(x))),
        userLessonProgress: List<UserLessonProgress>.from(
            json["userLessonProgress"]
                .map((x) => UserLessonProgress.fromJson(x))),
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
        "enrollmentsCount": enrollmentsCount ?? 0,
        "fullProgress": fullProgress,
        "durationSeconds": durationSeconds,
        "pricingOptions": pricingOptions == null
            ? []
            : List<dynamic>.from(pricingOptions!.map((x) => x.toJson())),
        "chapters": List<dynamic>.from(chapters.map((x) => x.toJson())),
        "userLessonProgress":
            List<dynamic>.from(userLessonProgress.map((x) => x.toJson())),
      };
}

class Chapter {
  String id;
  String title;
  String imageUrl;
  String? price;
  bool owned;
  List<Lesson> lessons;

  Chapter({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.owned,
    required this.lessons,
    required this.price,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) => Chapter(
        price: json["price"] ?? '',
        id: json["id"],
        title: json["title"],
        imageUrl: json["imageUrl"],
        owned: json["owned"],
        lessons:
            List<Lesson>.from(json["lessons"].map((x) => Lesson.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "price": price ?? '',
        "id": id,
        "title": title,
        "imageUrl": imageUrl,
        "owned": owned,
        "lessons": List<dynamic>.from(lessons.map((x) => x.toJson())),
      };
}

class Lesson {
  String id;
  String title;
  String? price;
  int durationSeconds;
  bool? owned;
  String imageUrl;
  List<dynamic> quizes;

  Lesson({
    required this.price,
    required this.id,
    required this.title,
    required this.durationSeconds,
    required this.owned,
    required this.imageUrl,
    required this.quizes,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        price: json["price"],
        id: json["id"],
        title: json["title"],
        durationSeconds: json["durationSeconds"],
        owned: json["owned"],
        imageUrl: json["imageUrl"],
        quizes: List<dynamic>.from(json["quizes"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "price": price,
        "id": id,
        "title": title,
        "durationSeconds": durationSeconds,
        "owned": owned,
        "imageUrl": imageUrl,
        "quizes": List<dynamic>.from(quizes.map((x) => x)),
      };
}

class Quize {
  String? id;
  String? title;

  Quize({
    this.id,
    this.title,
  });

  factory Quize.fromJson(Map<String, dynamic> json) => Quize(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id ?? '',
        "title": title ?? '',
      };
}

class Instructor {
  String id;
  String fullName;
  String imageUrl;
  String role;
  String brief;
  int? coursesCount;

  Instructor({
    required this.id,
    required this.fullName,
    required this.imageUrl,
    required this.role,
    required this.brief,
    this.coursesCount,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) => Instructor(
        id: json["id"],
        fullName: json["fullName"],
        imageUrl: json["imageUrl"],
        role: json["role"],
        brief: json["brief"],
        coursesCount: json["coursesCount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "fullName": fullName,
        "imageUrl": imageUrl,
        "role": role,
        "brief": brief,
        "coursesCount": coursesCount,
      };
}

class UserLessonProgress {
  String? id;
  String? lessonId;
  bool? finished;
  int? finishedDurationSeconds;

  UserLessonProgress({
    this.id,
    this.lessonId,
    this.finished,
    this.finishedDurationSeconds,
  });

  factory UserLessonProgress.fromJson(Map<String, dynamic> json) =>
      UserLessonProgress(
        id: json["id"] ?? '',
        lessonId: json["lessonId"] ?? '',
        finished: json["finished"] ?? false,
        finishedDurationSeconds: json["finishedDurationSeconds"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id ?? '',
        "lessonId": lessonId ?? '',
        "finished": finished ?? false,
        "finishedDurationSeconds": finishedDurationSeconds ?? 0,
      };
}

class PricingOption {
  String? id;
  String? type;
  String? name;
  String? description;
  String? price;
  String? lessonRange;
  bool? isActive;
  int? startLessonIndex;
  int? endLessonIndex;
  List<dynamic>? includedLessonIds;
  List<dynamic>? includedChapterIds;

  PricingOption({
    this.id,
    this.type,
    this.name,
    this.description,
    this.price,
    this.lessonRange,
    this.isActive,
    this.startLessonIndex,
    this.endLessonIndex,
    this.includedLessonIds,
    this.includedChapterIds,
  });

  factory PricingOption.fromJson(Map<String, dynamic> json) => PricingOption(
        id: json["id"],
        type: json["type"],
        name: json["name"],
        description: json["description"],
        price: json["price"],
        lessonRange: json["lessonRange"],
        isActive: json["isActive"],
        startLessonIndex: json["startLessonIndex"],
        endLessonIndex: json["endLessonIndex"],
        includedLessonIds: json["includedLessonIds"] == null
            ? []
            : List<dynamic>.from(json["includedLessonIds"]!.map((x) => x)),
        includedChapterIds: json["includedChapterIds"] == null
            ? []
            : List<dynamic>.from(json["includedChapterIds"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "name": name,
        "description": description,
        "price": price,
        "lessonRange": lessonRange,
        "isActive": isActive,
        "startLessonIndex": startLessonIndex,
        "endLessonIndex": endLessonIndex,
        "includedLessonIds": includedLessonIds == null
            ? []
            : List<dynamic>.from(includedLessonIds!.map((x) => x)),
        "includedChapterIds": includedChapterIds == null
            ? []
            : List<dynamic>.from(includedChapterIds!.map((x) => x)),
      };
}
