import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/booking_request_model.dart';
import 'package:salonetic/data/services/network_response.dart';
import 'package:salonetic/data/urls.dart';


class BookingController extends GetxController {
  bool _loading = false;
  String? _errorMessage;

  bool get loading => _loading;
  String? get errorMessage => _errorMessage;

  Future<bool> createBooking({
    required BookingRequestModel request,
    required String token,
  }) async {
    _loading = true;
    update();

    final NetworkResponse response = await Get.find<NetworkCaller>().postRequest(
      url: Urls.book,
      body: request.toJson(),
      token: token,
    );

    if (response.isSuccess) {
      _loading = false;
      _errorMessage = null;
      update();
      return true;
    } else {
      _loading = false;
      _errorMessage = response.errorMassage;
      update();
      return false;
    }
  }
}
