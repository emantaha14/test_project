import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/mark_finished_model.dart';

abstract class MarkFinishedRepo {
  Future<Either<Failure, MarkFinishedModel>> markLessonFinished(
      String lessonId);
}
