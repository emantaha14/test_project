// To parse this JSON data, do
//
//     final myCartModel = myCartModelFromJson(jsonString);

import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

MyCartModel myCartModelFromJson(String str) =>
    MyCartModel.fromJson(json.decode(str));

String myCartModelToJson(MyCartModel data) => json.encode(data.toJson());

class MyCartModel extends BaseResponse {
  bool? success;
  CartData? data;

  MyCartModel({
    this.success,
    this.data,
    super.error,
  });

  factory MyCartModel.fromJson(Map<String, dynamic> json) => MyCartModel(
        success: json["success"],
        data: json["data"] == null ? null : CartData.fromJson(json["data"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": data?.toJson(),
        "error": error,
      };
}

class CartData {
  String? id;
  String? userId;
  String? subTotal;
  List<dynamic>? discounts;
  String? totalDiscountAmount;
  String? fees;
  String? total;
  List<Item>? items;

  CartData({
    this.id,
    this.userId,
    this.subTotal,
    this.discounts,
    this.totalDiscountAmount,
    this.fees,
    this.total,
    this.items,
  });

  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
        id: json["id"],
        userId: json["userId"],
        subTotal: json["subTotal"],
        discounts: json["discounts"] == null
            ? []
            : List<dynamic>.from(json["discounts"]!.map((x) => x)),
        totalDiscountAmount: json["totalDiscountAmount"],
        fees: json["fees"],
        total: json["total"],
        items: json["items"] == null
            ? []
            : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "subTotal": subTotal,
        "discounts": discounts == null
            ? []
            : List<dynamic>.from(discounts!.map((x) => x)),
        "totalDiscountAmount": totalDiscountAmount,
        "fees": fees,
        "total": total,
        "items": items == null
            ? []
            : List<dynamic>.from(items!.map((x) => x.toJson())),
      };
}

class Item {
  String? cartItemId;
  String? type;
  String? id;
  String? title;
  String? price;
  String? imageUrl;
  String? packageType;
  String? packageDescription;
  Course? course;

  Item({
    this.cartItemId,
    this.type,
    this.id,
    this.title,
    this.price,
    this.imageUrl,
    this.packageType,
    this.packageDescription,
    this.course,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        cartItemId: json["cartItemId"],
        type: json["type"],
        id: json["id"],
        title: json["title"],
        price: json["price"],
        imageUrl: json["imageUrl"],
        packageType: json["packageType"],
        packageDescription: json["packageDescription"],
        course: json["course"] == null ? null : Course.fromJson(json["course"]),
      );

  Map<String, dynamic> toJson() => {
        "cartItemId": cartItemId,
        "type": type,
        "id": id,
        "title": title,
        "price": price,
        "imageUrl": imageUrl,
        "packageType": packageType,
        "packageDescription": packageDescription,
        "course": course?.toJson(),
      };
}

class Course {
  String? id;
  String? title;

  Course({
    this.id,
    this.title,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        id: json["id"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };
}
