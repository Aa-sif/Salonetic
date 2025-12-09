import 'package:get/get.dart';
import 'package:salonetic/data/model/shop_model.dart';

class ShopSearchController extends GetxController {
  List<ShopModel> original = [];
  List<ShopModel> filtered = [];

  void setInitialList(List<ShopModel> list) {
    original = List.from(list);
    filtered = List.from(list);
    update();
  }

  // ------------------ SEARCH ------------------
  void search(String keyword) {
    keyword = keyword.toLowerCase();

    filtered = original.where((shop) {
      return shop.name.toLowerCase().contains(keyword);
    }).toList();

    update();
  }

  // ------------------ SORT: TOP RATED ------------------
  void sortTopRated() {
    filtered.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    update();
  }

  // ------------------ SORT: A → Z ------------------
  void sortAZ() {
    filtered.sort((a, b) => a.name.compareTo(b.name));
    update();
  }

  // ------------------ SORT: Z → A ------------------
  void sortZA() {
    filtered.sort((a, b) => b.name.compareTo(a.name));
    update();
  }
}
