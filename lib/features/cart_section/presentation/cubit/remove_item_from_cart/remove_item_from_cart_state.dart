part of 'remove_item_from_cart_cubit.dart';

@immutable
sealed class RemoveItemFromCartState {}

final class RemoveItemFromCartInitial extends RemoveItemFromCartState {}

final class RemoveItemFromCartSuccessState extends RemoveItemFromCartState {
  final RemoveItemFromCartModel removeItemFromCartResponse;

  RemoveItemFromCartSuccessState({required this.removeItemFromCartResponse});
}

final class RemoveItemFromCartErrorState extends RemoveItemFromCartState {
  final Failure failure;

  RemoveItemFromCartErrorState({required this.failure});
}

final class RemoveItemFromCartLoadingState extends RemoveItemFromCartState {}
