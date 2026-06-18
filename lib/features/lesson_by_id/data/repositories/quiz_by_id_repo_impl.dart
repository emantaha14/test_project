import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/lesson_by_id/data/data_sources/quiz_by_id_data_source.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/domain/repositories/quiz_by_id_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';
import '../../../../../core/helper/network/network_info.dart';

class QuizByIdRepoImpl implements QuizByIdRepo {
  final QuizByIdDataSource quizByIdDataSource;
  final NetworkInfo networkInfo;

  QuizByIdRepoImpl(
      {required this.quizByIdDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, QuizByIdModel>> getQuizById(
      String quizId) async {

      try {
        final response = await quizByIdDataSource.getQuizById(quizId);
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
