part of 'my_orders_cubit.dart';

@immutable
sealed class MyOrdersState {}

final class MyOrdersInitial extends MyOrdersState {}

final class MyOrdersSuccessState extends MyOrdersState {
  final MyOrdersModel myOrdersResponse;

  MyOrdersSuccessState({required this.myOrdersResponse});
}

final class MyOrdersErrorState extends MyOrdersState {
  final Failure failure;

  MyOrdersErrorState({required this.failure});
}

final class MyOrdersLoadingState extends MyOrdersState {}
