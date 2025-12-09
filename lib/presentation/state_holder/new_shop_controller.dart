import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';


class NewShopController extends GetxController {
  bool _inProgress = false;
  String? _errorMessage;
  List<ShopModel> _newShops = [];

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  List<ShopModel> get newShops => _newShops;

  @override
  void onInit() {
    super.onInit();
    getNewShops();
  }

  Future<bool> getNewShops() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.newShops, token: '',
    );

    if (response.isSuccess) {
      isSuccess = true;
      _newShops = (response.responseData as List).map((e) => ShopModel.fromJson(e)).toList();
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMassage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }
}
