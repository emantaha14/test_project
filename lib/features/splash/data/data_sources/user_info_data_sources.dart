import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/user_info_model.dart';

abstract class UserInfoDataSources {
  Future<UserInfoModel> getUserInfo();
}

class UserInfoDataSourcesImpl implements UserInfoDataSources {
  @override
  Future<UserInfoModel> getUserInfo() async {
    const baseUrl = '$BASE_URL/user/me';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      final getUserInfo = UserInfoModel.fromJson(response.data);
      return getUserInfo;
    } else {
      throw ServerException();
    }
  }
}
