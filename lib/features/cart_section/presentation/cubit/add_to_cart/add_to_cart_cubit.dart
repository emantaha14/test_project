import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/usecases/add_to_cart_usecase.dart';

part 'add_to_cart_state.dart';

class AddToCartCubit extends Cubit<AddToCartState> {
  final AddToCartUseCase addToCartUseCase;

  AddToCartCubit({required this.addToCartUseCase}) : super(AddToCartInitial());

  void addToCart({required String packageId}) async {
    emit(AddToCartLoadingState());
    final addToCartOrFailure = await addToCartUseCase.call(packageId);
    addToCartOrFailure.fold(
      (failure) {
        emit(AddToCartErrorState(failure: failure));
      },
      (response) {
        emit(AddToCartSuccessState(addToCartResponse: response));
      },
    );
  }
}
