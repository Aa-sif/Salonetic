class OwnerServiceModel {
  final int id;
  final String name;
  final double cost;
  final int duration;

  OwnerServiceModel({
    required this.id,
    required this.name,
    required this.cost,
    required this.duration,
  });

  factory OwnerServiceModel.fromJson(Map<String, dynamic> json) {
    return OwnerServiceModel(
      id: json['id'],
      name: json['name'],
      cost: json['cost'].toDouble(),
      duration: json['duration'],
    );
  }
}
