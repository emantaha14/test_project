import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pop_course/features/home/data/models/create_order_model.dart';
import 'package:pop_course/features/home/domain/usecases/create_order_usecase.dart';

import '../../../../../core/helper/error_handler/failures.dart';

part 'create_order_state.dart';

class CreateOrderCubit extends Cubit<CreateOrderState> {
  final CreateOrderUseCase createOrderUseCase;

  CreateOrderCubit({required this.createOrderUseCase})
      : super(CreateOrderInitial());

  void createNewOrder() async {
    emit(CreateOrderLoadingState());
    final createOrderOrFailure = await createOrderUseCase.call();
    createOrderOrFailure.fold(
      (failure) {
        emit(CreateOrderErrorState(failure: failure));
      },
      (response) {
        emit(CreateOrderSuccessState(createOrderModel: response));
      },
    );
  }
}
