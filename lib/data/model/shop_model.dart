// class ShopModel {
//   final int id;
//   final int ownerId;
//   final String name;
//   final double? locationLat;
//   final double? locationLng;
//   final double? rating;
//
//   ShopModel({
//     required this.id,
//     required this.ownerId,
//     required this.name,
//     this.locationLat,
//     this.locationLng,
//     this.rating,
//   });
//
//   factory ShopModel.fromJson(Map<String, dynamic> json) {
//     return ShopModel(
//       id: json['id']??0,
//       ownerId: json['owner_id']??0,
//       name: json['name'] ?? ''??'N/A',
//       locationLat: json['location_lat']?.toDouble()??0.0,
//       locationLng: json['location_lng']?.toDouble()??0.0,
//       rating: json['rating']?.toDouble()??0.0,
//     );
//   }
// }
class ShopModel {
  final int id;
  final int ownerId;
  final String name;
  final double? locationLat;
  final double? locationLng;
  final double? rating;

  // NEW optional fields
  final String? location; // human-readable address / locality
  final String? type;     // "Salon", "Spa", etc.
  final String? image;    // URL or asset path (optional)

  ShopModel({
    required this.id,
    required this.ownerId,
    required this.name,
    this.locationLat,
    this.locationLng,
    this.rating,
    this.location,
    this.type,
    this.image,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: json['id'] is int ? json['id'] : int.tryParse("${json['id']}") ?? 0,
      ownerId: json['owner_id'] is int
          ? json['owner_id']
          : int.tryParse("${json['owner_id']}") ?? 0,
      name: json['name'] ?? '',
      locationLat: json['location_lat'] != null
          ? (json['location_lat'] is num
          ? (json['location_lat'] as num).toDouble()
          : double.tryParse("${json['location_lat']}"))
          : null,
      locationLng: json['location_lng'] != null
          ? (json['location_lng'] is num
          ? (json['location_lng'] as num).toDouble()
          : double.tryParse("${json['location_lng']}"))
          : null,
      rating: json['rating'] != null
          ? (json['rating'] is num
          ? (json['rating'] as num).toDouble()
          : double.tryParse("${json['rating']}"))
          : null,
      // NEW fields with safe fallbacks
      location: json['location'] ?? json['address'] ?? null,
      type: json['type'] ?? json['category'] ?? null,
      image: json['image'] ?? json['cover_image'] ?? null,
    );
  }
}
