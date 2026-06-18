import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/datasources/add_to_cart_data_source.dart';
import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';
import 'package:pop_course/features/cart_section/domain/repositories/add_to_cart_repo.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class AddToCartRepoImpl implements AddToCartRepo {
  final AddToCartDataSource addToCartDataSource;
  final NetworkInfo networkInfo;

  AddToCartRepoImpl(
      {required this.addToCartDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AddToCartModel>> addToCart(
      String packageId) async {

      try {
        final response =
            await addToCartDataSource.addToCart(packageId);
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
