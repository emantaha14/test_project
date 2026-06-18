import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

MyOrdersModel myOrdersModelFromJson(String str) =>
    MyOrdersModel.fromJson(json.decode(str));

String myOrdersModelToJson(MyOrdersModel data) => json.encode(data.toJson());

class MyOrdersModel extends BaseResponse {
  bool success;
  List<OrderData> data;

  MyOrdersModel({
    required this.success,
    required this.data,
    required super.error,
  });

  factory MyOrdersModel.fromJson(Map<String, dynamic> json) => MyOrdersModel(
    success: json["success"],
    data: List<OrderData>.from(json["data"].map((x) => OrderData.fromJson(x))),
    error: json["error"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "error": error,
  };
}

class OrderData {
  String id;
  String status;
  String total;
  DateTime createdAt;
  DateTime updatedAt;
  List<OrderItem> items;

  OrderData({
    required this.id,
    required this.status,
    required this.total,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) => OrderData(
    id: json["id"],
    status: json["status"],
    total: json["total"],
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    items: List<OrderItem>.from(json["items"].map((x) => OrderItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "status": status,
    "total": total,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "items": List<dynamic>.from(items.map((x) => x.toJson())),
  };
}

class OrderItem {
  String cartItemId;
  String type;
  String id;
  String title;
  String price;
  String imageUrl;
  Chapter? course;
  Chapter? chapter;

  OrderItem({
    required this.cartItemId,
    required this.type,
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.course,
    this.chapter,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    cartItemId: json["cartItemId"],
    type: json["type"],
    id: json["id"],
    title: json["title"],
    price: json["price"],
    imageUrl: json["imageUrl"],
    course: json["course"] != null ? Chapter.fromJson(json["course"]) : null,
    chapter: json["chapter"] != null ? Chapter.fromJson(json["chapter"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "cartItemId": cartItemId,
    "type": type,
    "id": id,
    "title": title,
    "price": price,
    "imageUrl": imageUrl,
    "course": course?.toJson(),
    "chapter": chapter?.toJson(),
  };
}

class Chapter {
  String? id;
  Title? title;

  Chapter({
    this.id,
    this.title,
  });

  factory Chapter.fromJson(Map<String, dynamic> json) => Chapter(
    id: json["id"],
    title: json["title"] != null ? titleValues.map[json["title"]] : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title != null ? titleValues.reverse[title] : null,
  };
}

enum Title { CHAPTER_1, CHAPTER_2, JAVA_SCRIPT }

final titleValues = EnumValues({
  "Chapter 1": Title.CHAPTER_1,
  "Chapter 2": Title.CHAPTER_2,
  "JavaScript": Title.JAVA_SCRIPT
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
