import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  bool _loading = true;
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
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_allowed) {
      // User refused login → take them back
      return const Scaffold(
        body: Center(child: Text("Please sign in to view bookings.")),
      );
    }

    // =============================
    // BOOKING LIST UI (unchanged)
    // =============================
    final List<Map<String, dynamic>> bookings = [];

    return Scaffold(
      backgroundColor: const Color(0xFFF6EBFF),
      appBar: AppBar(
        title: const Text("Your Bookings"),
        backgroundColor: Colors.white,
      ),
      body: bookings.isEmpty
          ? const Center(
        child: Text(
          'Your Bookings will appear here.',
          style: TextStyle(fontSize: 20, color: Colors.purple),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bookings.length,
        itemBuilder: (context, i) {
          final booking = bookings[i];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(booking['serviceName'] ?? ''),
              subtitle: Text('Time: ${booking['selectedTime'] ?? ""}'),
              trailing: Text(
                booking['servicePrice'] ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
