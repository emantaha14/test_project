import 'package:pop_course/features/home/data/models/my_orders_model.dart';
import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';

abstract class MyOrdersDataSource {
  Future<MyOrdersModel> getMyOrders();
}

class MyOrdersDataSourceImpl implements MyOrdersDataSource {
  @override
  Future<MyOrdersModel> getMyOrders() async {
    const baseUrl = '$BASE_URL/orders/my';

    final response = await ApiServices.getData(urll: baseUrl);
    if (response.statusCode == 200) {
      print(response.data);
      final getMyOrdersResponse = MyOrdersModel.fromJson(response.data);
      return getMyOrdersResponse;
    } else {
      throw ServerException();
    }
  }
}
