import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/home/data/models/create_order_model.dart';

abstract class CreateOrderRepo {
  Future<Either<Failure, CreateOrderModel>> createNewOrder();
}
