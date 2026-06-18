import 'package:dartz/dartz.dart';
import 'package:pop_course/features/cart_section/data/datasources/whatsapp_data_source.dart';
import 'package:pop_course/features/cart_section/data/models/whats_app_model.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class WhatsAppRepoImpl {
  final WhatsappDataSource whatsappDataSource;
  final NetworkInfo networkInfo;

  WhatsAppRepoImpl(
      {required this.whatsappDataSource, required this.networkInfo});

  Future<Either<Failure, WhatsAppModel>> getWhatsAppLink() async {
    try {
      final response = await whatsappDataSource.getWhatsappLink();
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
