import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';
import 'package:salonetic/data/model/owner_service_model.dart';
import 'package:salonetic/data/urls.dart';

class OwnerServiceController extends GetxController {
  bool loading = false;
  List<OwnerServiceModel> services = [];
  String? errorMessage;

  Future<void> loadServices() async {
    loading = true;
    update();

    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.ownerGetServices,
      token: token!,
    );

    if (response.isSuccess) {
      services = (response.responseData as List)
          .map((e) => OwnerServiceModel.fromJson(e))
          .toList();
      errorMessage = null;
    } else {
      errorMessage = response.errorMassage;
    }

    loading = false;
    update();
  }

  Future<bool> addService(String name, double cost, int duration) async {
    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().postRequest(
      url: Urls.ownerAddService(name, cost, duration),
      token: token!,
    );

    if (response.isSuccess) {
      await loadServices();
      return true;
    }

    errorMessage = response.errorMassage;
    return false;
  }

  Future<bool> deleteService(int id) async {
    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().deleteRequest(
      url: Urls.ownerDeleteService(id),
      token: token!,
    );

    if (response.isSuccess) {
      services.removeWhere((item) => item.id == id);
      update();
      return true;
    }

    errorMessage = response.errorMassage;
    return false;
  }
}
