import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/service_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';

class ServiceController extends GetxController {
  bool loading = false;
  String? error;
  List<ServiceModel> services = [];

  Future<void> fetchServices(int shopId) async {
    loading = true;
    update();

    NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.shopServices(shopId),
      token: "",
    );

    if (response.isSuccess) {
      error = null;
      services = (response.responseData as List)
          .map((e) => ServiceModel.fromJson(e))
          .toList();
    } else {
      error = response.errorMassage;
    }

    loading = false;
    update();
  }
}
