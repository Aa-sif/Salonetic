import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/data/urls.dart';

class ShopListController extends GetxController {
  bool _inProgress = false;
  String? _errorMessage;
  List<ShopModel> _shopList = [];

  List<ShopModel> get shopList => _shopList;
  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;

  @override
  void onInit() {
    super.onInit();
    getShopList();
  }

  Future<bool> getShopList() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    final response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.shopList, token: '',
    );

    if (response.isSuccess) {
      isSuccess = true;
      _shopList = (response.responseData as List).map((e) => ShopModel.fromJson(e)).toList();
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMassage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }
}
