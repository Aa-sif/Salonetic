class BookingModel {
  final int id;
  final String serviceName;
  final String shopName;
  final String bookingTime;
  final String status;

  BookingModel({
    required this.id,
    required this.serviceName,
    required this.shopName,
    required this.bookingTime,
    required this.status,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final serviceData = json["service"];
    final shopData = json["shop"];

    return BookingModel(
      id: json["id"],
      serviceName: serviceData?["name"] ?? "Unknown Service",
      shopName: shopData?["name"] ?? "Unknown Shop",
      bookingTime: json["booking_time"] ?? "",
      status: json["status"] ?? "pending",
    );
  }
}
