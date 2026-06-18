import 'package:pop_course/features/auth/login/data/models/login_model.dart';
import 'package:pop_course/features/auth/login/domain/entities/login_entity.dart';

import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';

abstract class LoginRemoteDataSources {
  Future<Login> login(String email, String password);
}

class LoginDataSourcesImpl implements LoginRemoteDataSources {
  @override
  Future<Login> login(String email, String password) async {
    const baseUrl = '$BASE_URL/auth/login';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "email": email,
      "password": password,
    });
    if (response.statusCode == 200) {
      print(response.data);
      final loginResponse = LoginModel.fromJson(response.data);
      return loginResponse;
    } else {
      print(response.statusCode);
      throw ServerException();
    }
  }
}
