import 'package:pop_course/features/auth/signup/domain/entities/verify_email_entity.dart';
import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../models/verify_email_model.dart';

abstract class ResendVerifyEmailDataSources {
  Future<ResendVerifyEmail> resendVerifyEmail();
}

class ResendVerifyEmailDataSourcesImpl implements ResendVerifyEmailDataSources {
  @override
  Future<ResendVerifyEmail> resendVerifyEmail() async {
    const baseUrl = '$BASE_URL/auth/verify/resend';

    final response = await ApiServices.postData(
      urll: baseUrl,
      data: {},
    );
    if (response.statusCode == 200) {
      final resendVerifyEmail = ResendVerifyEmailModel.fromJson(response.data);
      return resendVerifyEmail;
    } else {
      throw ServerException();
    }
  }
}
