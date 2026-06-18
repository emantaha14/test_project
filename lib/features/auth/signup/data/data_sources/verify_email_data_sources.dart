import 'package:pop_course/features/auth/signup/domain/entities/verify_email_entity.dart';
import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../models/verify_email_model.dart';

abstract class VerifyEmailDataSources {
  Future<VerifyEmail> verifyEmail(String verifyCode);
}

class VerifyEmailDataSourcesImpl implements VerifyEmailDataSources {
  @override
  Future<VerifyEmail> verifyEmail(String verifyCode) async {
    const baseUrl = '$BASE_URL/auth/verify';

    final response = await ApiServices.postData(
      urll: baseUrl,
      data: {
        "token": verifyCode,
      },
    );
    if (response.statusCode == 200) {
      final verifyEmailModel = VerifyEmailModel.fromJson(response.data);
      return verifyEmailModel;
    } else {
      throw ServerException();
    }
  }
}
