import 'package:pop_course/features/home/data/models/create_order_model.dart';
import '../../../../../core/helper/constants.dart';
import '../../../../../core/helper/error_handler/error_exception.dart';
import '../../../../../core/networking/api_services.dart';

abstract class CreateOrderDataSource {
  Future<CreateOrderModel> createNewOrder();
}

class CreateOrderDataSourceImpl implements CreateOrderDataSource {
  @override
  Future<CreateOrderModel> createNewOrder() async {
    const baseUrl = '$BASE_URL/orders/create';

    final response = await ApiServices.putData(urll: baseUrl, data: {});
    if (response.statusCode == 200) {
      print(response.data);
      final createOrderResponse = CreateOrderModel.fromJson(response.data);
      return createOrderResponse;
    } else {
      throw ServerException();
    }
  }
}
