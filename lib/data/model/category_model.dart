class CategoryModel {
  final int id;
  final String name;
  final String? icon;

  CategoryModel({required this.id, required this.name, this.icon});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
    );
  }
}

class CategoryListModel {
  final List<CategoryModel> categories;

  CategoryListModel({required this.categories});

  factory CategoryListModel.fromJson(List<dynamic> list) {
    return CategoryListModel(
      categories: list.map((e) => CategoryModel.fromJson(e)).toList(),
    );
  }
}
