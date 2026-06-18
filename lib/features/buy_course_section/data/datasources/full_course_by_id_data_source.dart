import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class FullCourseByIdDataSource {
  Future<FullCourseByIdModel> getFullCourseById(String id);
}

class FullCourseByIdDataSourceImpl implements FullCourseByIdDataSource {
  @override
  Future<FullCourseByIdModel> getFullCourseById(String id) async {
    var url = '$BASE_URL/courses/$id';

    final response = await ApiServices.getData(urll: url);
    if (response.statusCode == 200) {
      print(response.data);
      final courseByIdResponse = FullCourseByIdModel.fromJson(response.data);
      return courseByIdResponse;
    } else {
      throw ServerException();
    }
  }
}
