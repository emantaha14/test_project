import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

SubmitQuizModel submitQuizModelFromJson(String str) =>
    SubmitQuizModel.fromJson(json.decode(str));

String submitQuizModelToJson(SubmitQuizModel data) =>
    json.encode(data.toJson());

class SubmitQuizModel extends BaseResponse {
  bool success;
  String submissionId;
  int score;
  int total;

  SubmitQuizModel(
      {required this.success,
      required this.submissionId,
      required this.score,
      required this.total,
      required super.error});

  factory SubmitQuizModel.fromJson(Map<String, dynamic> json) =>
      SubmitQuizModel(
        success: json["success"],
        submissionId: json["submissionId"],
        score: json["score"],
        total: json["total"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "submissionId": submissionId,
        "score": score,
        "total": total,
        "error": error,
      };
}
