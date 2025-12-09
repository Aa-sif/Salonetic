import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/booking_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';

class CustomerBookingsController extends GetxController {
  bool loading = false;
  String? errorMessage;
  List<BookingModel> bookings = [];

  Future<void> loadBookings() async {
    loading = true;
    update();

    final token = await AuthGuard.getToken();

    NetworkResponse response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.customerBookings,
      token: token!,
    );

    if (response.isSuccess) {
      errorMessage = null;
      bookings = (response.responseData as List).map((e) => BookingModel.fromJson(e)).toList();
    } else {
      errorMessage = response.errorMassage;
    }

    loading = false;
    update();
  }
}
