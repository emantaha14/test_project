import 'package:pop_course/features/auth/signup/domain/entities/signup_entity.dart';

import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../models/signup_model.dart';

abstract class SignupDataRemoteSources {
  Future<Signup> signup(
      String fullName, String email, String phoneNumber, String password);
}

class SignupRemoteDataSourcesImpl implements SignupDataRemoteSources {
  @override
  Future<Signup> signup(String fullName, String email, String phoneNumber,
      String password) async {
    const baseUrl = '$BASE_URL/auth/register';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "password": password,
    });
    if (response.statusCode == 201) {
      final signUpResponse = SignupModel.fromJson(response.data);
      return signUpResponse;
    } else {
      throw ServerException();
    }
  }
}
