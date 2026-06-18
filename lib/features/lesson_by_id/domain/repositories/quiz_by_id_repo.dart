import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';

abstract class QuizByIdRepo {
  Future<Either<Failure, QuizByIdModel>> getQuizById(String quizId);
}
