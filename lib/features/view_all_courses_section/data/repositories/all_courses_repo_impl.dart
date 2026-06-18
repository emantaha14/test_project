import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/view_all_courses_section/data/datasources/all_courses_datasource.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';
import '../../domain/repositories/all_courses_repo.dart';
import '../models/all_courses_model.dart';

class AllCoursesRepoImpl implements AllCoursesRepo {
  final AllCoursesDataSource allCoursesDataSource;
  final NetworkInfo networkInfo;

  AllCoursesRepoImpl(
      {required this.allCoursesDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AllCoursesModel>> getAllCourses() async {

      try {
        final response = await allCoursesDataSource.getAllCourses();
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

