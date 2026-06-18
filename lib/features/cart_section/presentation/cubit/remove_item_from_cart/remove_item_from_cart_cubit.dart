import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/cart_section/data/models/remove_item_from_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/usecases/remove_item_from_cart_usecase.dart';

part 'remove_item_from_cart_state.dart';

class RemoveItemFromCartCubit extends Cubit<RemoveItemFromCartState> {
  final RemoveItemFromCartUsCase removeItemFromCartUsCase;

  RemoveItemFromCartCubit({required this.removeItemFromCartUsCase})
      : super(RemoveItemFromCartInitial());

  void removeItemFromCart({required String itemId}) async {
    emit(RemoveItemFromCartLoadingState());
    final removeOrFailure = await removeItemFromCartUsCase.call(itemId);
    removeOrFailure.fold(
      (failure) {
        emit(RemoveItemFromCartErrorState(failure: failure));
      },
      (response) {
        emit(RemoveItemFromCartSuccessState(
            removeItemFromCartResponse: response));
      },
    );
  }
}
