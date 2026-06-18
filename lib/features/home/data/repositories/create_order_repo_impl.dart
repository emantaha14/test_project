import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/data/datasources/create_order_data_source.dart';
import 'package:pop_course/features/home/data/models/create_order_model.dart';
import 'package:pop_course/features/home/domain/repositories/create_order_repo.dart';

import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class CreateOrderRepoImpl implements CreateOrderRepo {
  final CreateOrderDataSource createOrderDataSource;
  final NetworkInfo networkInfo;

  CreateOrderRepoImpl(
      {required this.createOrderDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, CreateOrderModel>> createNewOrder() async {
    try {
      final response = await createOrderDataSource.createNewOrder();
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
