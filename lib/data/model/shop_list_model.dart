import 'package:salonetic/data/model/shop_model.dart';

class ShopListModel {
  final List<ShopModel> shops;

  ShopListModel({required this.shops});

  factory ShopListModel.fromJson(dynamic jsonArray) {
    List<ShopModel> list = [];

    if (jsonArray is List) {
      list = jsonArray.map((e) => ShopModel.fromJson(e)).toList();
    }

    return ShopListModel(shops: list);
  }
}