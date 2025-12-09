import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';

class RecommendedShopController extends GetxController {
  bool _inProgress = false;
  String? _errorMessage;
  List<ShopModel> _recommendedShops = [];

  bool get inProgress => _inProgress;
  String? get errorMessage => _errorMessage;
  List<ShopModel> get recommendedShops => _recommendedShops;

  @override
  void onInit() {
    super.onInit();
    getRecommendedShops();
  }

  Future<bool> getRecommendedShops() async {
    bool isSuccess = false;
    _inProgress = true;
    update();

    final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.recommended, token: '',
    );

    if (response.isSuccess) {
      isSuccess = true;
      _recommendedShops = (response.responseData as List).map((e) => ShopModel.fromJson(e)).toList();
      _errorMessage = null;
    } else {
      _errorMessage = response.errorMassage;
    }

    _inProgress = false;
    update();
    return isSuccess;
  }
}
