import 'package:dartz/dartz.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/quiz_by_id_repo.dart';
import '../../../../../core/helper/error_handler/failures.dart';

class QuizByIdUseCase {
  final QuizByIdRepo quizByIdRepo;

  QuizByIdUseCase({required this.quizByIdRepo});

  Future<Either<Failure, QuizByIdModel>> call(String quizId) async {
    return await quizByIdRepo.getQuizById(quizId);
  }
}
