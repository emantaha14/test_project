import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/data/models/create_order_model.dart';
import 'package:pop_course/features/home/domain/repositories/create_order_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';

class CreateOrderUseCase {
  final CreateOrderRepo createOrderRepo;

  CreateOrderUseCase({required this.createOrderRepo});

  Future<Either<Failure, CreateOrderModel>> call() async {
    return await createOrderRepo.createNewOrder();
  }
}
