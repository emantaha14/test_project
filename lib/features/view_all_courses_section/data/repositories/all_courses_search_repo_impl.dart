import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/all_courses_search_data_source.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_search_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/all_courses_search_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class AllCoursesSearchRepoImpl implements AllCoursesSearchRepo {
  final AllCoursesSearchDataSource allCoursesSearchDataSource;
  final NetworkInfo networkInfo;

  AllCoursesSearchRepoImpl(
      {required this.allCoursesSearchDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AllCoursesSearchModel>> searchAllCourses(String allCoursesSearchQuery) async {

      try {
        final response = await allCoursesSearchDataSource.searchAllCourses(allCoursesSearchQuery);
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

