class OwnerTodayBookingModel {
  final int id;
  final String customer;
  final String service;
  final String date;
  final String time;
  final String status;

  OwnerTodayBookingModel({
    required this.id,
    required this.customer,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
  });

  factory OwnerTodayBookingModel.fromJson(Map<String, dynamic> json) {
    return OwnerTodayBookingModel(
      id: json["id"],
      customer: json["customer"] ?? "Unknown",
      service: json["service"] ?? "",
      date: json["date"],
      time: json["time"],
      status: json["status"],
    );
  }
}
