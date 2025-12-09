class OwnerBookingModel {
  final int id;
  final String customer;
  final String service;
  final String date;
  final String time;
  final String status;

  OwnerBookingModel({
    required this.id,
    required this.customer,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
  });

  factory OwnerBookingModel.fromJson(Map<String, dynamic> json) {
    return OwnerBookingModel(
      id: json["id"],
      customer: json["customer"],
      service: json["service"],
      date: json["date"],
      time: json["time"],
      status: json["status"],
    );
  }
}
