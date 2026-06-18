import 'package:pop_course/features/lesson_by_id/data/models/mark_finished_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class MarkFinishedDataSource {
  Future<MarkFinishedModel> markLessonFinished(String lessonId);
}

class MarkFinishedDataSourceImpl implements MarkFinishedDataSource {
  @override
  Future<MarkFinishedModel> markLessonFinished(String lessonId) async {
    final baseUrl = '$BASE_URL/lessons/$lessonId/mark-finished';

    final response = await ApiServices.postData(urll: baseUrl, data: {});
    if (response.statusCode == 200) {
      print(response.data);
      final markLessonFinishedResponse =
          MarkFinishedModel.fromJson(response.data);
      return markLessonFinishedResponse;
    } else {
      throw ServerException();
    }
  }
}
