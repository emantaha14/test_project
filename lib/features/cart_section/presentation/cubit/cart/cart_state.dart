


import 'package:flutter/cupertino.dart';

import '../../../../../core/helper/error_handler/failures.dart';
import '../../../data/models/cart_model.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

final class CartSuccessState extends CartState {
  final MyCartModel myCartModel;

  CartSuccessState({required this.myCartModel});
}

final class CartErrorState extends CartState {
  final Failure failure;

  CartErrorState({required this.failure});
}

final class CartLoadingState extends CartState {}
