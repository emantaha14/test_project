import 'package:bloc/bloc.dart';
import 'package:pop_course/features/cart_section/domain/usecases/popular_courses_usecase.dart';

import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartUseCase cartUseCase;

  CartCubit({required this.cartUseCase}) : super(CartInitial());

  void getMyCart() async {
    emit(CartLoadingState());
    final cartOrFailure = await cartUseCase.call();
    cartOrFailure.fold(
      (failure) {
        emit(CartErrorState(failure: failure));
      },
      (myCart) {
        emit(CartSuccessState(myCartModel: myCart));
      },
    );
  }
}
