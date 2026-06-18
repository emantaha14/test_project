import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';
import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class AddToCartDataSource {
  Future<AddToCartModel> addToCart(String packageId);
}

class AddToCartDataSourceImpl implements AddToCartDataSource {
  @override
  Future<AddToCartModel> addToCart(String packageId) async {
    var addToCartUrl = '$BASE_URL/cart/add';

    final response = await ApiServices.postData(urll: addToCartUrl, data: {
      "packageId": packageId,
    });
    if (response.statusCode == 200) {
      print(response.data);
      final addToCartResponse = AddToCartModel.fromJson(response.data);
      return addToCartResponse;
    } else {
      throw ServerException();
    }
  }
}
