import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/remove_item_from_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/repositories/remove_item_from_cart_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';

class RemoveItemFromCartUsCase {
  final RemoveItemFromCartRepo removeItemFromCartRepo;

  RemoveItemFromCartUsCase({required this.removeItemFromCartRepo});

  Future<Either<Failure, RemoveItemFromCartModel>> call(String itemId) async {
    return await removeItemFromCartRepo.removeItemFromCart(itemId);
  }
}
