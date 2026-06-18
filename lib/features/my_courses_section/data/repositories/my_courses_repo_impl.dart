import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/my_courses_section/data/datasources/my_courses_datasource.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';
import '../../domain/repositories/my_courses_repo.dart';
import '../models/my_courses_model.dart';

class MyCoursesRepoImpl implements MyCoursesRepo {
  final MyCoursesDatasource myCoursesDatasource;
  final NetworkInfo networkInfo;

  MyCoursesRepoImpl(
      {required this.myCoursesDatasource, required this.networkInfo});

  @override
  Future<Either<Failure, MyCoursesModel>> getMyCourses() async {
    try {
      final response = await myCoursesDatasource.getMyCourses();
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
