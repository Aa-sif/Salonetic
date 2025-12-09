import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/staff_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';

class StaffController extends GetxController {
  bool loading = false;
  String? error;
  List<StaffModel> staff = [];

  Future<void> loadStaff(int shopId) async {
    loading = true;
    update();

    NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.shopStaff(shopId),
      token: "",
    );

    if (response.isSuccess) {
      error = null;
      staff = (response.responseData as List)
          .map((e) => StaffModel.fromJson(e))
          .toList();
    } else {
      error = response.errorMassage;
    }

    loading = false;
    update();
  }
}
