import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';

class CreateShopController extends GetxController {
  String shopName = "";
  LatLng? selectedLocation;
  bool loading = false;

  void setShopName(String name) {
    shopName = name;
    update();
  }

  void setLocation(LatLng latLng) {
    selectedLocation = latLng;
    update();
  }

  Future<bool> createShop() async {
    if (shopName.isEmpty || selectedLocation == null) {
      Get.snackbar("Error", "Please enter shop name & select location");
      return false;
    }

    loading = true;
    update();

    final token = await AuthGuard.getToken();

    final response = await Get.find<NetworkCaller>().postRequest(
      url: Urls.ownerCreateShop,
      token: token!,
      body: {
        "name": shopName,
        "location_lat": selectedLocation!.latitude,
        "location_lng": selectedLocation!.longitude,
      },
    );

    loading = false;
    update();

    if (!response.isSuccess) {
      Get.snackbar("Error", response.errorMassage ?? "Failed to create shop");
      return false;
    }

    return true;
  }
}
