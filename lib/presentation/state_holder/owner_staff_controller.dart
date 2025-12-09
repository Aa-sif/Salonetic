import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/owner_staff_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';

class OwnerStaffController extends GetxController {
  bool loading = false;
  String? errorMessage;
  List<OwnerStaffModel> staffList = [];

  @override
  void onInit() {
    super.onInit();
    loadStaff();
  }

  Future<void> loadStaff() async {
    loading = true;
    update();

    final token = await AuthGuard.getToken();
    if (token == null) {
      errorMessage = "Not authenticated";
      loading = false;
      update();
      return;
    }

    final NetworkResponse res = await Get.find<NetworkCaller>().getRequest(
      url: Urls.ownerStaffList,
      token: token,
    );

    if (res.isSuccess) {
      errorMessage = null;
      staffList = (res.responseData as List)
          .map((e) => OwnerStaffModel.fromJson(e))
          .toList();
    } else {
      errorMessage = res.errorMassage;
    }

    loading = false;
    update();
  }

  Future<bool> addStaff(String name, String role) async {
    final token = await AuthGuard.getToken();
    if (token == null) return false;

    final NetworkResponse res = await Get.find<NetworkCaller>().postRequest(
      url: Urls.ownerAddStaff(name,role),
      token: token,
    );

    if (res.isSuccess) {
      loadStaff();
      return true;
    }

    errorMessage = res.errorMassage;
    return false;
  }

  Future<bool> deleteStaff(int id) async {
    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().deleteRequest(
      url: Urls.ownerDeleteStaff(id),
      token: token!,
    );

    if (response.isSuccess) {
      staffList.removeWhere((s) => s.id == id);
      update();
      return true;
    }

    Get.snackbar("Error", response.errorMassage ?? "Failed to delete staff");
    return false;
  }

}
