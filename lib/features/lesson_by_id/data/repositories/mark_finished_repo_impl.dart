import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/mark_finished_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/models/mark_finished_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/mark_finished_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class MarkFinishedRepoImpl implements MarkFinishedRepo {
  final MarkFinishedDataSource markFinishedDataSource;
  final NetworkInfo networkInfo;

  MarkFinishedRepoImpl(
      {required this.markFinishedDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, MarkFinishedModel>> markLessonFinished(
      String lessonId) async {
    try {
      final response =
          await markFinishedDataSource.markLessonFinished(lessonId);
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
