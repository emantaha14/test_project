import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/lesson_by_id_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/lesson_by_id_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class LessonByIdRepoImpl implements LessonByIdRepo {
  final LessonByIdDataSource lessonByIdDataSource;
  final NetworkInfo networkInfo;

  LessonByIdRepoImpl(
      {required this.lessonByIdDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, LessonByIdModel>> getLessonById(
      String lessonId) async {
    try {
      final response = await lessonByIdDataSource.getLessonById(lessonId);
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
