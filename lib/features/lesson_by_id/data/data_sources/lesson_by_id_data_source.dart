import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class LessonByIdDataSource {
  Future<LessonByIdModel> getLessonById(String lessonId);
}

class LessonByIdDataSourceImpl implements LessonByIdDataSource {
  @override
  Future<LessonByIdModel> getLessonById(String lessonId) async {
    final baseUrl = '$BASE_URL/lessons/$lessonId';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final lessonByIdResponse = LessonByIdModel.fromJson(response.data);
      return lessonByIdResponse;
    } else {
      throw ServerException();
    }
  }
}
