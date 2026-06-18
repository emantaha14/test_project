import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/submit_quiz_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/models/submit_quiz_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/submit_quiz_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class SubmitQuizRepoImpl implements SubmitQuizRepo {
  final SubmitQuizDataSource submitQuizDataSource;
  final NetworkInfo networkInfo;

  SubmitQuizRepoImpl(
      {required this.submitQuizDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SubmitQuizModel>> submitQuiz(
      String quizId, List<Map<String, String>> answers) async {
    try {
      final response = await submitQuizDataSource.submitQuiz(quizId, answers);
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
