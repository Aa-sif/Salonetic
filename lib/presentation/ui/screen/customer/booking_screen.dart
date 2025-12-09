import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/state_holder/customer_bookings_controller.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  bool _loadingAuth = true;
  bool _allowed = false;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final ok = await AuthGuard.ensureAuth(AuthRole.customer);
    setState(() {
      _allowed = ok;
      _loadingAuth = false;
    });

    if (ok) {
      Get.find<CustomerBookingsController>().loadBookings();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingAuth) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (!_allowed) {
      return const Scaffold(
        body: Center(child: Text("Please sign in to view bookings.")),
      );
    }

    return GetBuilder<CustomerBookingsController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6EBFF),
          appBar: AppBar(
            title: const Text("Your Bookings"),
            backgroundColor: Colors.white,
          ),
          body: _buildBody(controller),
        );
      },
    );
  }

  Widget _buildBody(CustomerBookingsController controller) {
    if (controller.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.errorMessage != null) {
      return Center(child: Text("Error: ${controller.errorMessage}"));
    }

    if (controller.bookings.isEmpty) {
      return const Center(
        child: Text(
          "No bookings found.",
          style: TextStyle(fontSize: 20, color: Colors.purple),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.bookings.length,
      itemBuilder: (_, i) {
        final b = controller.bookings[i];

        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(
              b.serviceName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Shop: ${b.shopName}"),
                Text("When: ${b.bookingTime}"),
              ],
            ),
            trailing: Text(
              b.status,
              style: TextStyle(
                color: b.status == "pending" ? Colors.orange : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}
