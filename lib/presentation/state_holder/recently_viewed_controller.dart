import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/data/services/device_service.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';

class RecentlyViewedController extends GetxController {
  bool _loading = false;
  String? _errorMessage;
  List<ShopModel> _recentShops = [];

  bool get loading => _loading;
  String? get errorMessage => _errorMessage;
  List<ShopModel> get recentShops => _recentShops;

  final String deviceId = DeviceService.getDeviceId();

  @override
  void onInit() {
    super.onInit();
    loadRecentShops();
  }

  Future<void> addRecent(ShopModel shop) async {
    await Get.find<NetworkCaller>().postRequest(
      url: "${Urls.recentView}?device_id=$deviceId&shop_id=${shop.id}",
      token: "",
    );

    // Reload list after adding
    loadRecentShops();
  }

  Future<void> loadRecentShops() async {
    _loading = true;
    update();

    final NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: "${Urls.recentView}?device_id=$deviceId",
      token: "",
    );

    if (response.isSuccess) {
      _errorMessage = null;
      _recentShops = (response.responseData as List).map((e) => ShopModel.fromJson(e)).toList();
    } else {
      _errorMessage = response.errorMassage;
    }

    _loading = false;
    update();
  }
}
