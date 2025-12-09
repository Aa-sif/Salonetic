import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/model/shop_model.dart';

class OwnerShopController extends GetxController {
  bool loading = false;
  String? errorMessage;
  ShopModel? shop;

  Future<void> loadMyShop(String token) async {
    loading = true;
    update();

    final NetworkResponse res = await Get.find<NetworkCaller>().getRequest(
      url: Urls.ownerMyShop,
      token: token,
    );

    if (res.isSuccess) {
      if (res.responseData["exists"] == true) {
        shop = ShopModel.fromJson(res.responseData["shop"]);
      } else {
        shop = null;
      }
    } else {
      errorMessage = res.errorMassage;
    }

    loading = false;
    update();
  }

  Future<bool> updateShopName(String token, String newName) async {
    final NetworkResponse res = await Get.find<NetworkCaller>().putRequest(
      url: Urls.ownerUpdateShop(newName),
      token: token,
    );

    if (res.isSuccess) {
      shop = ShopModel.fromJson(res.responseData["shop"]);
      update();
      return true;
    }

    errorMessage = res.errorMassage;
    update();
    return false;
  }
}
