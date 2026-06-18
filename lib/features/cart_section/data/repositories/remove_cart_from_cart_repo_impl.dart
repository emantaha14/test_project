import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/datasources/remove_item_from_cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/models/remove_item_from_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/repositories/remove_item_from_cart_repo.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class RemoveCartFromCartRepoImpl implements RemoveItemFromCartRepo {
  final RemoveItemFromCartDataSource removeItemFromCartDataSource;
  final NetworkInfo networkInfo;

  RemoveCartFromCartRepoImpl(
      {required this.removeItemFromCartDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, RemoveItemFromCartModel>> removeItemFromCart(
      String itemId) async {
    try {
      final response =
          await removeItemFromCartDataSource.removeItemFromCart(itemId);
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
