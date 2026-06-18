import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/features/home/data/models/my_orders_model.dart';
import 'package:pop_course/features/home/domain/usecases/my_orders_usecase.dart';

import '../../../../../core/helper/error_handler/failures.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  final MyOrdersUseCase myOrdersUseCase;

  MyOrdersCubit({required this.myOrdersUseCase}) : super(MyOrdersInitial());

  void getMyOrders() async {
    emit(MyOrdersLoadingState());
    final myOrdersOrFailure = await myOrdersUseCase.call();
    myOrdersOrFailure.fold(
      (failure) {
        emit(MyOrdersErrorState(failure: failure));
      },
      (response) {
        emit(MyOrdersSuccessState(myOrdersResponse: response));
      },
    );
  }
}
