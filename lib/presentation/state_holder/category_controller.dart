import 'package:get/get.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/model/category_model.dart';
import 'package:salonetic/data/urls.dart';

class CategoryController extends GetxController {
  bool _loading = false;
  String? _error;
  List<CategoryModel> _categories = [];

  bool get loading => _loading;
  List<CategoryModel> get categories => _categories;
  String? get error => _error;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    _loading = true;
    update();

    final response = await Get.find<NetworkCaller>().getRequest(
      url: Urls.categories,
      token: "",
    );

    if (response.isSuccess) {
      _error = null;
      _categories = CategoryListModel.fromJson(response.responseData).categories;
    } else {
      _error = response.errorMassage;
    }

    _loading = false;
    update();
  }
}
