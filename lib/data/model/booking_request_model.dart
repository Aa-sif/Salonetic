class BookingRequestModel {
  final int serviceId;
  final String bookingTime;

  BookingRequestModel({
    required this.serviceId,
    required this.bookingTime,
  });

  Map<String, dynamic> toJson() {
    return {
      "service_id": serviceId,
      "booking_time": bookingTime,
    };
  }
}
