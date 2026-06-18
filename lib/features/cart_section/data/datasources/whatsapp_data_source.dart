import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/whats_app_model.dart';

abstract class WhatsappDataSource {
  Future<WhatsAppModel> getWhatsappLink();
}

class WhatsappDataSourceImpl implements WhatsappDataSource {
  @override
  Future<WhatsAppModel> getWhatsappLink() async {
    var url = '$BASE_URL/app/settings';

    final response = await ApiServices.getData(urll: url);
    if (response.statusCode == 200) {
      print(response.data);
      final whatsappResponse = WhatsAppModel.fromJson(response.data);
      return whatsappResponse;
    } else {
      throw ServerException();
    }
  }
}
