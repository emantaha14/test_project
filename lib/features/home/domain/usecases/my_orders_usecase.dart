import 'package:dartz/dartz.dart';
import 'package:pop_course/features/home/data/models/my_orders_model.dart';
import 'package:pop_course/features/home/domain/repositories/my_orders_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';

class MyOrdersUseCase {
  final MyOrdersRepo myOrdersRepo;

  MyOrdersUseCase({required this.myOrdersRepo});

  Future<Either<Failure, MyOrdersModel>> call() async {
    return await myOrdersRepo.getMyOrders();
  }
}
