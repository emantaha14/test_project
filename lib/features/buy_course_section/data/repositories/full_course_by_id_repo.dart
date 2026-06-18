import 'package:dartz/dartz.dart';
import 'package:pop_course/features/buy_course_section/data/datasources/full_course_by_id_data_source.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';
import '../../domain/repositories/full_course_by_id_repo.dart';

class FullCourseByIdRepoImpl implements FullCourseByIdRepo {
  final FullCourseByIdDataSource fullCourseByIdDataSource;
  final NetworkInfo networkInfo;

  FullCourseByIdRepoImpl(
      {required this.fullCourseByIdDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, FullCourseByIdModel>> getCourseById(String id) async {
    try {
      final response = await fullCourseByIdDataSource.getFullCourseById(id);
      if (response.success == ApiInternalStatus.SUCCESS) {
        return Right(response);
      } else {
        print(response.error);
        return Left(Failure(
            response.errorCode!, response.error ?? ResponseMessage.DEFAULT));
      }
    } catch (error) {
      return Left(ErrorHandler.handle(error).failure);
    }
  }
}
