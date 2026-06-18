import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../models/edit_page_model.dart';

abstract class ChangePasswordDataSource {
  Future<ChangePasswordModel> changePassword(String oldPass, String newPass);
}

class ChangePasswordDataSourceImpl implements ChangePasswordDataSource {
  @override
  Future<ChangePasswordModel> changePassword(
      String oldPass, String newPass) async {
    const baseUrl = '$BASE_URL/user/change-password';

    final response = await ApiServices.postData(
        urll: baseUrl, data: {"oldPassword": oldPass, "newPassword": newPass});
    if (response.statusCode == 200) {
      print(response.data);
      final changePassResponse = ChangePasswordModel.fromJson(response.data);
      return changePassResponse;
    } else {
      throw ServerException();
    }
  }
}

abstract class ChangeDataDataSource {
  Future<ChangeDataModel> changeData(
      String fullName, String phoneNumber, String email);
}

class ChangeDataDataSourceImpl implements ChangeDataDataSource {
  @override
  Future<ChangeDataModel> changeData(
      String fullName, String phoneNumber, String email) async {
    const baseUrl = '$BASE_URL/user/change-data';

    final response = await ApiServices.postData(urll: baseUrl, data: {
      "fullName": fullName,
      "phoneNumber": phoneNumber,
      "email": email,
    });
    if (response.statusCode == 200) {
      print(response.data);
      final changeDataResponse = ChangeDataModel.fromJson(response.data);
      return changeDataResponse;
    } else {
      throw ServerException();
    }
  }
}
