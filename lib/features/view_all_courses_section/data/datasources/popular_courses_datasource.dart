import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/popular_courses_model.dart';

abstract class PopularCoursesDataSource {
  Future<PopularCoursesModel> getPopularCourses();
}

class PopularCoursesDataSourceImpl implements PopularCoursesDataSource {
  @override
  Future<PopularCoursesModel> getPopularCourses() async {
    const baseUrl = '$BASE_URL/courses/popular';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final popularCoursesResponse =
          PopularCoursesModel.fromJson(response.data);
      return popularCoursesResponse;
    } else {
      throw ServerException();
    }
  }
}
