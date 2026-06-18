import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/home/data/models/my_orders_model.dart';

abstract class MyOrdersRepo {
  Future<Either<Failure, MyOrdersModel>> getMyOrders();
}
