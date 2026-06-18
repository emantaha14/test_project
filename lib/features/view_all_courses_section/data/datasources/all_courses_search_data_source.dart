import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_search_model.dart';

import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/popular_courses_model.dart';

abstract class AllCoursesSearchDataSource {
  Future<AllCoursesSearchModel> searchAllCourses(String allCoursesSearchQuery);
}

class AllCoursesSearchDataSourceImpl implements AllCoursesSearchDataSource {
  @override
  Future<AllCoursesSearchModel> searchAllCourses(
      String allCoursesSearchQuery) async {
    final baseUrl = '$BASE_URL/courses/search?query=$allCoursesSearchQuery';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final allCoursesSearchResponse =
          AllCoursesSearchModel.fromJson(response.data);
      return allCoursesSearchResponse;
    } else {
      throw ServerException();
    }
  }
}
