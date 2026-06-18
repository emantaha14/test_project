import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class QuizByIdDataSource {
  Future<QuizByIdModel> getQuizById(String quizId);
}

class QuizByIdDataSourceImpl implements QuizByIdDataSource {
  @override
  Future<QuizByIdModel> getQuizById(String quizId) async {
    final baseUrl = '$BASE_URL/lessons/quiz/$quizId';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final quizByIdResponse = QuizByIdModel.fromJson(response.data);
      return quizByIdResponse;
    } else {
      throw ServerException();
    }
  }
}
