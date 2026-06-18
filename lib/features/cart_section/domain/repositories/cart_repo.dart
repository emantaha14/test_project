import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/models/cart_model.dart';

import '../../../../core/helper/error_handler/failures.dart';

abstract class CartRepo {
  Future<Either<Failure, MyCartModel>> getMyCart();
}
