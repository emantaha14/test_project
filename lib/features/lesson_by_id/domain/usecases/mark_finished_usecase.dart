import 'package:dartz/dartz.dart';
import 'package:pop_course/features/lesson_by_id/data/models/mark_finished_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/mark_finished_repo.dart';

import '../../../../../core/helper/error_handler/failures.dart';

class MarkFinishedUseCase {
  final MarkFinishedRepo markFinishedRepo;

  MarkFinishedUseCase({required this.markFinishedRepo});

  Future<Either<Failure, MarkFinishedModel>> call(String lessonId) async {
    return await markFinishedRepo.markLessonFinished(lessonId);
  }
}
