part of 'add_to_cart_cubit.dart';

@immutable
sealed class AddToCartState {}

final class AddToCartInitial extends AddToCartState {}

final class AddToCartSuccessState extends AddToCartState {
  final AddToCartModel addToCartResponse;

  AddToCartSuccessState({required this.addToCartResponse});
}

final class AddToCartErrorState extends AddToCartState {
  final Failure failure;

  AddToCartErrorState({required this.failure});
}

final class AddToCartLoadingState extends AddToCartState {}
