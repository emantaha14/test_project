import 'package:dartz/dartz.dart';
import 'package:pop_course/features/buy_course_section/data/datasources/full_course_by_id_data_source.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import 'package:pop_course/features/cart_section/data/datasources/cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/models/cart_model.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';
import '../../domain/repositories/cart_repo.dart';

class CartRepoImpl implements CartRepo {
  final CartDataSource cartDataSource;
  final NetworkInfo networkInfo;

  CartRepoImpl({required this.cartDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, MyCartModel>> getMyCart() async {
    try {
      final response = await cartDataSource.getMyCart();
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
