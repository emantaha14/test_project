import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

LessonByIdModel lessonByIdModelFromJson(String str) =>
    LessonByIdModel.fromJson(json.decode(str));

String lessonByIdModelToJson(LessonByIdModel data) =>
    json.encode(data.toJson());

class LessonByIdModel extends BaseResponse {
  final bool success;
  final LessonData data;

  LessonByIdModel({
    required this.success,
    required this.data,
    required super.error,
  });

  factory LessonByIdModel.fromJson(Map<String, dynamic> json) {
    return LessonByIdModel(
      success: json["success"] ?? false,
      data: LessonData.fromJson(json["data"] ?? {}),
      error: json["error"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
        "error": error,
      };
}

class LessonData {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final int durationSeconds;
  final List<Quiz> quizzes;
  final List<Attachment> attachments;
  final VideoData? videoData;
  final dynamic videoSrc;

  LessonData({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.durationSeconds,
    required this.quizzes,
    required this.attachments,
    this.videoData,
    this.videoSrc,
  });

  factory LessonData.fromJson(Map<String, dynamic> json) => LessonData(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
        description: json["description"] ?? '',
        imageUrl: json["imageUrl"] ?? '',
        durationSeconds: json["durationSeconds"] ?? 0,
        quizzes: json["quizzes"] != null
            ? List<Quiz>.from(json["quizzes"].map((x) => Quiz.fromJson(x)))
            : [],
        attachments: json["attachments"] != null
            ? List<Attachment>.from(
                json["attachments"].map((x) => Attachment.fromJson(x)))
            : [],
        videoData: json["videoData"] != null &&
                json["videoData"] is Map<String, dynamic>
            ? VideoData.fromJson(json["videoData"])
            : null,
        videoSrc: json["videoSrc"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "imageUrl": imageUrl,
        "durationSeconds": durationSeconds,
        "quizzes": List<dynamic>.from(quizzes.map((x) => x.toJson())),
        "attachments": List<dynamic>.from(attachments.map((x) => x.toJson())),
        "videoData": videoData?.toJson() ?? {},
        // Ensuring empty object instead of null
        "videoSrc": videoSrc,
      };
}

class Attachment {
  final String id;
  final String title;
  final String url;

  Attachment({
    required this.id,
    required this.title,
    required this.url,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
        url: json["url"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "url": url,
      };
}

class Quiz {
  String? id;
  String? title;

  Quiz({
    this.id,
    this.title,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };
}

class VideoData {
  final String otp;
  final String playbackInfo;

  VideoData({
    required this.otp,
    required this.playbackInfo,
  });

  factory VideoData.fromJson(Map<String, dynamic> json) => VideoData(
        otp: json["otp"] ?? '',
        playbackInfo: json["playbackInfo"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "otp": otp,
        "playbackInfo": playbackInfo,
      };
}
