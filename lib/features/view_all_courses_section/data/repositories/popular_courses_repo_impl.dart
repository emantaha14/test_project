import 'package:dartz/dartz.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/popular_courses_datasource.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/popular_courses_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/popular_courses_repo.dart';
import '../../../../core/helper/error_handler/error_handler.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../../../core/helper/network/network_info.dart';

class PopularCoursesRepoImpl implements PopularCoursesRepo {
  final PopularCoursesDataSource popularCoursesDataSource;
  final NetworkInfo networkInfo;

  PopularCoursesRepoImpl(
      {required this.popularCoursesDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, PopularCoursesModel>> getPopularCourses() async {
    try {
      final response = await popularCoursesDataSource.getPopularCourses();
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
