class OwnerStaffModel {
  final int id;
  final String name;
  final String role;

  OwnerStaffModel({
    required this.id,
    required this.name,
    required this.role,
  });

  factory OwnerStaffModel.fromJson(Map<String, dynamic> json) {
    return OwnerStaffModel(
      id: json['id'],
      name: json['name'],
      role: json['role'],
    );
  }
}
