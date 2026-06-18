import 'package:dartz/dartz.dart';
import 'package:pop_course/features/lesson_by_id/data/models/submit_quiz_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/submit_quiz_repo.dart';
import '../../../../../core/helper/error_handler/failures.dart';

class SubmitQuizUseCase {
  final SubmitQuizRepo submitQuizRepo;

  SubmitQuizUseCase({required this.submitQuizRepo});

  Future<Either<Failure, SubmitQuizModel>> call(
      String quizId, List<Map<String, String>> answers) async {
    return await submitQuizRepo.submitQuiz(quizId, answers);
  }
}
