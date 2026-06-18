import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/all_courses_model.dart';

abstract class AllCoursesDataSource {
  Future<AllCoursesModel> getAllCourses();
}

class AllCoursesDataSourceImpl implements AllCoursesDataSource {
  @override
  Future<AllCoursesModel> getAllCourses() async {
    const baseUrl = '$BASE_URL/courses/search';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final allCoursesResponse = AllCoursesModel.fromJson(response.data);
      return allCoursesResponse;
    } else {
      throw ServerException();
    }
  }
}
