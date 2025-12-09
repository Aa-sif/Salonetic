import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/data/model/booking_request_model.dart';
import 'package:salonetic/presentation/state_holder/booking_controller.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';

class BookingPage extends StatefulWidget {
  final int shopId;
  final int serviceId;
  final String serviceName;
  final String servicePrice;

  const BookingPage({
    super.key,
    required this.shopId,
    required this.serviceId,
    required this.serviceName,
    required this.servicePrice,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String? selectedTime;
  final List<String> timeSlots = [
    "10:00 AM", "11:00 AM", "12:00 PM",
    "1:00 PM", "2:00 PM", "3:00 PM",
    "4:00 PM", "5:00 PM", "6:00 PM",
  ];

  DateTime selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Book: ${widget.serviceName}")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GetBuilder<BookingController>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.serviceName,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                Text(widget.servicePrice,
                    style: const TextStyle(color: Colors.purple, fontSize: 16)),

                const SizedBox(height: 24),
                const Text("Select date", style: TextStyle(fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () => _selectDate(context),
                  child: Text("${selectedDate.toLocal()}".split(' ')[0]),
                ),

                const SizedBox(height: 20),
                const Text("Select time",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: timeSlots.map((slot) {
                    return ChoiceChip(
                      label: Text(slot),
                      selected: selectedTime == slot,
                      onSelected: (_) => setState(() => selectedTime = slot),
                    );
                  }).toList(),
                ),

                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (selectedTime == null || controller.loading)
                        ? null
                        : () async {
                      final ok = await AuthGuard.ensureAuth(AuthRole.customer);
                      if (!ok) return;

                      final token = await AuthGuard.getToken();

                      final request = BookingRequestModel(
                        serviceId: widget.serviceId,
                        bookingTime: "${selectedDate.toIso8601String().split('T')[0]} $selectedTime",
                      );

                      bool success = await controller.createBooking(
                        request: request,
                        token: token!,
                      );


                      if (success) {
                        showDialog(
                          builder: (_) => AlertDialog(
                            title: const Text("Booking Confirmed"),
                            content: Text(
                                "You booked ${widget.serviceName} at $selectedTime on ${selectedDate.toLocal()}"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Get.back();
                                  Get.back();
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          ), context: context,
                        );
                      } else {
                        Get.snackbar("Error", controller.errorMessage ?? "Booking failed");
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: controller.loading
                        ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                        : const Text("Confirm Booking"),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}