import 'dart:convert';

import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

CreateOrderModel createOrderModelFromJson(String str) =>
    CreateOrderModel.fromJson(json.decode(str));

String createOrderModelToJson(CreateOrderModel data) =>
    json.encode(data.toJson());

class CreateOrderModel extends BaseResponse {
  bool success;
  String orderId;

  /// Hosted payment page URL returned by the payment gateway. The user is
  /// redirected to this URL inside an in-app WebView to enter their card
  /// details and complete the payment. May be null/empty when the backend
  /// did not start a payment session (e.g. failure responses).
  String? paymentUrl;

  CreateOrderModel({
    required this.success,
    required this.orderId,
    this.paymentUrl,
    required super.error,
  });

  factory CreateOrderModel.fromJson(Map<String, dynamic> json) =>
      CreateOrderModel(
        success: json["success"],
        orderId: json["orderId"],
        paymentUrl: json["paymentUrl"] as String?,
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "orderId": orderId,
        "paymentUrl": paymentUrl,
        "error": error,
      };
}
