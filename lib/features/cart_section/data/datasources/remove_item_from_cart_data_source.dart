import 'package:pop_course/features/cart_section/data/models/add_to_cart_model.dart';
import 'package:pop_course/features/cart_section/data/models/remove_item_from_cart_model.dart';
import '../../../../core/helper/constants.dart';
import '../../../../core/helper/error_handler/error_exception.dart';
import '../../../../core/networking/api_services.dart';

abstract class RemoveItemFromCartDataSource {
  Future<RemoveItemFromCartModel> removeItemFromCart(String itemId);
}

class RemoveItemFromCartDataSourceImpl implements RemoveItemFromCartDataSource {
  @override
  Future<RemoveItemFromCartModel> removeItemFromCart(itemId) async {
    var addToCartUrl = '$BASE_URL/cart/remove';

    final response = await ApiServices.postData(urll: addToCartUrl, data: {
      "itemId": itemId,
    });
    if (response.statusCode == 200) {
      print(response.data);
      final removeItemFromCartResponse =
          RemoveItemFromCartModel.fromJson(response.data);
      return removeItemFromCartResponse;
    } else {
      throw ServerException();
    }
  }
}
