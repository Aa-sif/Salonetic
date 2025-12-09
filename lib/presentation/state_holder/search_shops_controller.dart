import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/presentation/state_holder/shop_list_controller.dart';

class SearchController extends GetxController {
  List<ShopModel> original = [];
  List<ShopModel> filtered = [];

  @override
  void onInit() {
    super.onInit();

    // Copy shop list from ShopListController
    final shopController = Get.find<ShopListController>();
    original = List.from(shopController.shopList);
    filtered = List.from(original);
  }

  // ---------------------
  // SEARCH
  // ---------------------
  void search(String query) {
    query = query.toLowerCase().trim();

    filtered = original.where((shop) {
      return shop.name.toLowerCase().contains(query) ||
          (shop.location ?? "").toLowerCase().contains(query);
    }).toList();

    update();
  }

  // ---------------------
  // SORTING
  // ---------------------
  void sortTopRated() {
    filtered.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    update();
  }

  void sortAZ() {
    filtered.sort((a, b) => a.name.compareTo(b.name));
    update();
  }

  void sortZA() {
    filtered.sort((a, b) => b.name.compareTo(a.name));
    update();
  }

  void sortNearby(double lat, double lng) {
    final distance = Distance();

    filtered.sort((a, b) {
      final d1 = distance(LatLng(lat, lng),
          LatLng(a.locationLat ?? 0, a.locationLng ?? 0));

      final d2 = distance(LatLng(lat, lng),
          LatLng(b.locationLat ?? 0, b.locationLng ?? 0));

      return d1.compareTo(d2);
    });

    update();
  }
}
