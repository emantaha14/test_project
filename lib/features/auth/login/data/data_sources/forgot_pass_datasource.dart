import 'package:pop_course/features/auth/login/data/models/forgot_pass_model.dart';

import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../../domain/entities/forgot_pass_entity.dart';

abstract class RequestResetPassRemoteDataSource {
  Future<ForgotPassword> requestResetPass(String email);
}

abstract class VerifyResetPassRemoteDataSource {
  Future<ForgotPassword> verifyResetPass(String email, String code);
}

abstract class ConfirmResetPassDataSource {
  Future<ForgotPassword> confirmResetPass(
      String email, String code, String password);
}

class RequestResetPasswordDataSourceImpl
    implements RequestResetPassRemoteDataSource {
  @override
  Future<ForgotPassword> requestResetPass(
    String email,
  ) async {
    const baseUrl = '$BASE_URL/auth/reset-password';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "email": email,
    });
    if (response.statusCode == 200) {
      print('yessssssssssssssss 200000000');
      print(response.data);
      final requestResetResponse = ForgotPasswordModel.fromJson(response.data);
      return requestResetResponse;
    } else {
      print('no dataaaaaaaaaaaaaa');
      throw ServerException();
    }
  }
}

class VerifyResetPassRemoteDataSourceImpl
    implements VerifyResetPassRemoteDataSource {
  @override
  Future<ForgotPassword> verifyResetPass(String email, String code) async {
    const baseUrl = '$BASE_URL/auth/reset-password/verify';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "email": email,
      "token": code,
    });
    if (response.statusCode == 200) {
      print('yessssssssssssssss 200000000');
      print(response.data);
      final verifyResetPass = ForgotPasswordModel.fromJson(response.data);
      return verifyResetPass;
    } else {
      print('no dataaaaaaaaaaaaaa');
      throw ServerException();
    }
  }
}

class ConfirmResetPassDataSourceImpl implements ConfirmResetPassDataSource {
  @override
  Future<ForgotPassword> confirmResetPass(
      String email, String code, String password) async {
    const baseUrl = '$BASE_URL/auth/reset-password/confirm';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "email": email,
      "token": code,
      "password": password,
    });
    if (response.statusCode == 200) {
      print('yessssssssssssssss 200000000');
      print(response.data);
      final confirmResetPass = ForgotPasswordModel.fromJson(response.data);
      return confirmResetPass;
    } else {
      print('no dataaaaaaaaaaaaaa');
      throw ServerException();
    }
  }
}
