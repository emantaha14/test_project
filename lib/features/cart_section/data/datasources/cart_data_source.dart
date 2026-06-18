import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';
import '../models/cart_model.dart';

abstract class CartDataSource {
  Future<MyCartModel> getMyCart();
}

class CartDataSourceImpl implements CartDataSource {
  @override
  Future<MyCartModel> getMyCart() async {
    var url = '$BASE_URL/cart/my';

    final response = await ApiServices.getData(urll: url);
    if (response.statusCode == 200) {
      print(response.data);
      final cartResponse = MyCartModel.fromJson(response.data);
      return cartResponse;
    } else {
      throw ServerException();
    }
  }
}
