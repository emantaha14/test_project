import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/submit_quiz_model.dart';

abstract class SubmitQuizRepo {
  Future<Either<Failure, SubmitQuizModel>> submitQuiz(
      String quizId, List<Map<String, String>> answers);
}
