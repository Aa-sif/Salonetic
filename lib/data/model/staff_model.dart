class StaffModel {
  final int id;
  final int shopId;
  final String name;
  final String role;

  StaffModel({
    required this.id,
    required this.shopId,
    required this.name,
    required this.role,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(
      id: json["id"],
      shopId: json["shop_id"],
      name: json["name"] ?? "",
      role: json["role"] ?? "",
    );
  }
}
