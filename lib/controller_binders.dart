import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/presentation/state_holder/booking_controller.dart';
import 'package:salonetic/presentation/state_holder/category_controller.dart';
import 'package:salonetic/presentation/state_holder/customer_bookings_controller.dart';
import 'package:salonetic/presentation/state_holder/new_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/create_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_booking_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_service_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_staff_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_today_booking_controller.dart';
import 'package:salonetic/presentation/state_holder/recently_viewed_controller.dart';
import 'package:salonetic/presentation/state_holder/recommended_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/search_shops_controller.dart';
import 'package:salonetic/presentation/state_holder/service_controller.dart';
import 'package:salonetic/presentation/state_holder/shop_list_controller.dart';
import 'package:salonetic/presentation/state_holder/shop_search_controller.dart';
import 'package:salonetic/presentation/state_holder/staff_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>NetworkCaller(),fenix: true);
    Get.lazyPut(()=>ShopListController(),fenix: true);
    Get.lazyPut(()=>NewShopController(),fenix: true);
    Get.lazyPut(()=>RecommendedShopController(),fenix: true);
    Get.lazyPut(()=>RecentlyViewedController(),fenix: true);
    Get.lazyPut(()=>CategoryController(),fenix: true);
    Get.lazyPut(()=>BookingController(),fenix: true);
    Get.lazyPut(()=>CustomerBookingsController(),fenix: true);
    Get.lazyPut(()=>ServiceController(),fenix: true);
    Get.lazyPut(()=>StaffController(),fenix: true);
    Get.lazyPut(()=>CreateShopController(),fenix: true);
    Get.lazyPut(()=>OwnerShopController(),fenix: true);
    Get.lazyPut(()=>OwnerStaffController(),fenix: true);
    Get.lazyPut(()=>OwnerServiceController(),fenix: true);
    Get.lazyPut(()=>OwnerBookingController(),fenix: true);
    Get.lazyPut(()=>OwnerTodayBookingController(),fenix: true);
    Get.lazyPut(()=>SearchController(),fenix: true);
    Get.lazyPut(()=>ShopSearchController(),fenix: true);
  }
}
