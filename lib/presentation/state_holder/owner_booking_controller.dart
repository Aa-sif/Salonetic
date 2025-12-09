import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/owner_booking_model.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';

class OwnerBookingController extends GetxController {
  bool loading = false;
  String? errorMessage;
  List<OwnerBookingModel> bookings = [];

  Future<void> loadBookings() async {
    loading = true;
    update();

    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.ownerBookings,
      token: token!,
    );

    if (response.isSuccess) {
      bookings = (response.responseData as List)
          .map((e) => OwnerBookingModel.fromJson(e))
          .toList();
      errorMessage = null;
    } else {
      errorMessage = response.errorMassage;
    }

    loading = false;
    update();
  }

  Future<bool> updateStatus(int bookingId, String status) async {
    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().putRequest(
      url: Urls.ownerUpdateBookingStatus(bookingId, status),
      token: token!,
    );

    if (response.isSuccess) {
      await loadBookings();
      return true;
    }

    errorMessage = response.errorMassage;
    return false;
  }
}
