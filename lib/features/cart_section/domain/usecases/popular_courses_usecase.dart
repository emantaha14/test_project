import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/cart_model.dart';
import 'package:pop_course/features/cart_section/domain/repositories/cart_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';

class CartUseCase {
  final CartRepo cartRepo;

  CartUseCase({required this.cartRepo});

  Future<Either<Failure, MyCartModel>> call() async {
    return await cartRepo.getMyCart();
  }
}
