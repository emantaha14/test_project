import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/data/models/submit_quiz_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class SubmitQuizDataSource {
  Future<SubmitQuizModel> submitQuiz(
      String quizId, List<Map<String, String>> quizAnswers);
}

class SubmitQuizDataSourceImpl implements SubmitQuizDataSource {
  @override
  Future<SubmitQuizModel> submitQuiz(
      String quizId, List<Map<String, String>> quizAnswers) async {
    final baseUrl = '$BASE_URL/lessons/quiz/$quizId';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "answers": quizAnswers,
    });
    if (response.statusCode == 200) {
      print(response.data);
      final submitQuizResponse = SubmitQuizModel.fromJson(response.data);
      return submitQuizResponse;
    } else {
      throw ServerException();
    }
  }
}
