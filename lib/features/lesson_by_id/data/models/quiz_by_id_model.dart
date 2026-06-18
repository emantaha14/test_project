import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

QuizByIdModel quizByIdModelFromJson(String str) =>
    QuizByIdModel.fromJson(json.decode(str));

String quizByIdModelToJson(QuizByIdModel? data) => json.encode(data?.toJson());

class QuizByIdModel extends BaseResponse {
  bool? success;
  QuizData? data;

  QuizByIdModel({
    this.success,
    this.data,
    required super.error,
  });

  factory QuizByIdModel.fromJson(Map<String, dynamic> json) => QuizByIdModel(
    success: json["success"],
    data: json["data"] == null ? null : QuizData.fromJson(json["data"]),
    error: json["error"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
    "error": error,
  };
}

class QuizData {
  String? id;
  String? title;
  bool? submitted;
  int? score;
  List<Question>? questions;

  QuizData({
    this.id,
    this.title,
    this.submitted,
    this.score,
    this.questions,
  });

  factory QuizData.fromJson(Map<String, dynamic> json) => QuizData(
    id: json["id"],
    title: json["title"],
    submitted: json["submitted"],
    score: json["score"],
    questions: json["questions"] == null
        ? null
        : List<Question>.from(
        json["questions"].map((x) => Question.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "submitted": submitted,
    "score": score,
    "questions": questions == null
        ? null
        : List<dynamic>.from(questions!.map((x) => x.toJson())),
  };
}

class Question {
  String? id;
  String? title;
  List<Option>? options;

  Question({
    this.id,
    this.title,
    this.options,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
    id: json["id"],
    title: json["title"],
    options: json["options"] == null
        ? null
        : List<Option>.from(json["options"].map((x) => Option.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "options": options == null
        ? null
        : List<dynamic>.from(options!.map((x) => x.toJson())),
  };
}

class Option {
  String? id;
  String? title;
  bool? isUserSelection;
  bool? isCorrect;

  Option({
    this.id,
    this.title,
    this.isUserSelection,
    this.isCorrect,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
    id: json["id"],
    title: json["title"],
    isUserSelection: json["isUserSelection"],
    isCorrect: json["isCorrect"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "isUserSelection": isUserSelection,
    "isCorrect": isCorrect,
  };
}