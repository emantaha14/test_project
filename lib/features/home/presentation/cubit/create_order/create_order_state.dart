part of 'create_order_cubit.dart';

@immutable
sealed class CreateOrderState {}

final class CreateOrderInitial extends CreateOrderState {}

final class CreateOrderSuccessState extends CreateOrderState {
  final CreateOrderModel createOrderModel;

  CreateOrderSuccessState({required this.createOrderModel});
}

final class CreateOrderErrorState extends CreateOrderState {
  final Failure failure;

  CreateOrderErrorState({required this.failure});
}

final class CreateOrderLoadingState extends CreateOrderState {}
