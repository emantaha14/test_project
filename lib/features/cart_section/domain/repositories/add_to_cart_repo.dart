import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';

import '../../../../core/helper/error_handler/failures.dart';

abstract class AddToCartRepo {
  Future<Either<Failure, AddToCartModel>> addToCart(
      String packageId);
}
