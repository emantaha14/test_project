import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/remove_item_from_cart_model.dart';
import '../../../../core/helper/error_handler/failures.dart';

abstract class RemoveItemFromCartRepo {
  Future<Either<Failure, RemoveItemFromCartModel>> removeItemFromCart(
      String itemId);
}
