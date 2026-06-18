import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';
import '../models/all_colleges_model.dart';

abstract class AllCollegesDataSources {
  Future<AllCollegesModel> getAllColleges();
}

class AllCollegesDataSourcesImpl implements AllCollegesDataSources {
  @override
  Future<AllCollegesModel> getAllColleges() async {
    const baseUrl = '$BASE_URL/colleges/all';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      final getAllColleges = AllCollegesModel.fromJson(response.data);
      return getAllColleges;
    } else {
      throw ServerException();
    }
  }
}
