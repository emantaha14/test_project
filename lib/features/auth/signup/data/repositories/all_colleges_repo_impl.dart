import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/core/helper/network/network_info.dart';
import 'package:pop_course/features/auth/signup/data/models/all_colleges_model.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/all_colleges_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../data_sources/all_colleges_data_sources.dart';

class AllCollegesRepoImpl implements AllCollegesRepo {
  AllCollegesDataSources allCollegesDataSources;
  NetworkInfo networkInfo;

  AllCollegesRepoImpl(
      {required this.allCollegesDataSources, required this.networkInfo});

  @override
  Future<Either<Failure, AllCollegesModel>> getAllColleges() async {
    try {
      final response = await allCollegesDataSources.getAllColleges();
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
