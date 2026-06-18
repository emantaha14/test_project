import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/data/datasources/my_orders_data_source.dart';
import 'package:pop_course/features/home/data/models/my_orders_model.dart';
import 'package:pop_course/features/home/domain/repositories/my_orders_repo.dart';

import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class MyOrdersRepoImpl implements MyOrdersRepo {
  final MyOrdersDataSource myOrdersDataSource;
  final NetworkInfo networkInfo;

  MyOrdersRepoImpl(
      {required this.myOrdersDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, MyOrdersModel>> getMyOrders() async {
    try {
      final response = await myOrdersDataSource.getMyOrders();
      if (response.success == ApiInternalStatus.SUCCESS) {
        return Right(response);
      } else {
        return Left(Failure(
            response.errorCode!, response.error ?? ResponseMessage.DEFAULT));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
