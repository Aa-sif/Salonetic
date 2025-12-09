class ServiceModel {
  final int id;
  final int shopId;
  final String name;
  final double cost;
  final int duration;

  ServiceModel({
    required this.id,
    required this.shopId,
    required this.name,
    required this.cost,
    required this.duration,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json["id"],
      shopId: json["shop_id"],
      name: json["name"] ?? "",
      cost: json["cost"] ?? 0.0,
      duration: json["duration"] ?? 0,
    );
  }
}
