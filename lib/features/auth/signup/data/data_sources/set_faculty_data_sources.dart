import 'package:pop_course/features/auth/signup/data/models/set_faculty_model.dart';

import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';

abstract class SetFacultyDataSources {
  Future<SetFacultyModel> setFaculty(String id);
}

class SetFacultyDataSourcesImpl implements SetFacultyDataSources {
  @override
  Future<SetFacultyModel> setFaculty(String id) async {
    const baseUrl = '$BASE_URL/user/set-faculty';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "facultyId": id,
    });
    if (response.statusCode == 200) {
      final setFaculty = SetFacultyModel.fromJson(response.data);
      return setFaculty;
    } else {
      throw ServerException();
    }
  }
}
