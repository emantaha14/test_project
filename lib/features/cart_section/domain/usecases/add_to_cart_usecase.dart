import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/repositories/add_to_cart_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';

class AddToCartUseCase {
  final AddToCartRepo addToCartRepo;

  AddToCartUseCase({required this.addToCartRepo});

  Future<Either<Failure, AddToCartModel>> call(
      String packageId) async {
    return await addToCartRepo.addToCart(packageId);
  }
}
