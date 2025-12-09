import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/owner_today_booking_model.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';

class OwnerTodayBookingController extends GetxController {
  bool loading = false;
  List<OwnerTodayBookingModel> bookings = [];
  String? errorMessage;

  Future<void> loadTodayBookings() async {
    loading = true;
    update();

    final token = await AuthPreferences.getToken();

    final response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.ownerTodayAppointments,
      token: token!,
    );

    if (response.isSuccess) {
      bookings = (response.responseData as List)
          .map((e) => OwnerTodayBookingModel.fromJson(e))
          .toList();
    } else {
      errorMessage = response.errorMassage;
    }

    loading = false;
    update();
  }
}
