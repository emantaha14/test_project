import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';

abstract class LessonByIdRepo {
  Future<Either<Failure, LessonByIdModel>> getLessonById(String lessonId);
}
