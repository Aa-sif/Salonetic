import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/state_holder/owner_booking_controller.dart';

class AppointmentsManagementScreen extends StatefulWidget {
  const AppointmentsManagementScreen({super.key});

  @override
  State<AppointmentsManagementScreen> createState() =>
      _AppointmentsManagementScreenState();
}

class _AppointmentsManagementScreenState
    extends State<AppointmentsManagementScreen> {

  late OwnerBookingController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<OwnerBookingController>();
    controller.loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OwnerBookingController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.pink[100],
            elevation: 1,
            title: const Text("Appointments", style: TextStyle(color: Colors.black)),
          ),
          body: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFDEBFF), Color(0xFFD6B4FE), Color(0xFF40E0D0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: controller.loading
                ? const Center(child: CircularProgressIndicator())
                : controller.bookings.isEmpty
                ? const Center(
              child: Text(
                "No appointments found!",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
                : ListView.builder(
              itemCount: controller.bookings.length,
              itemBuilder: (context, index) {
                final appt = controller.bookings[index];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.pink[50],
                      child: const Icon(Icons.person, color: Colors.pink),
                    ),
                    title: Text(appt.customer),
                    subtitle: Text(
                      '${appt.service} • ${appt.date} at ${appt.time}',
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: PopupMenuButton<String>(
                      icon: Chip(
                        label: Text(
                          appt.status,
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: _statusColor(appt.status),
                      ),
                      itemBuilder: (ctx) => const [
                        PopupMenuItem(
                            value: "confirmed", child: Text("Confirm")),
                        PopupMenuItem(
                            value: "completed", child: Text("Complete")),
                        PopupMenuItem(
                            value: "rejected", child: Text("Reject")),
                      ],
                      onSelected: (status) async {
                        final ok = await controller.updateStatus(
                            appt.id, status);
                        if (!ok) {
                          Get.snackbar("Error",
                              controller.errorMessage ?? "Update failed");
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case "confirmed":
        return Colors.green;
      case "completed":
        return Colors.blue;
      case "rejected":
        return Colors.red;
      default:
        return Colors.orange;
    }
  }
}
