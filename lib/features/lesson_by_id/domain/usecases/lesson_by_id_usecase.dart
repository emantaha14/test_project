import 'package:dartz/dartz.dart';
import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/lesson_by_id_repo.dart';

import '../../../../../core/helper/error_handler/failures.dart';

class LessonByIdUseCase {
  final LessonByIdRepo lessonByIdRepo;

  LessonByIdUseCase({required this.lessonByIdRepo});

  Future<Either<Failure, LessonByIdModel>> call(String lessonId) async {
    return await lessonByIdRepo.getLessonById(lessonId);
  }
}
