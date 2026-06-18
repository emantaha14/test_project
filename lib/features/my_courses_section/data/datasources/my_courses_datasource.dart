import 'package:pop_course/features/my_courses_section/data/models/my_courses_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class MyCoursesDatasource {
  Future<MyCoursesModel> getMyCourses();
}

class MyCoursesDataSourceImpl implements MyCoursesDatasource {
  @override
  Future<MyCoursesModel> getMyCourses() async {
    const baseUrl = '$BASE_URL/courses/my';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final myCoursesResponse = MyCoursesModel.fromJson(response.data);
      return myCoursesResponse;
    } else {
      throw ServerException();
    }
  }
}
