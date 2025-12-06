import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  final String serviceName;
  final String servicePrice;
  final VoidCallback? onBookingComplete; // <-- NEW

  const BookingPage({
    super.key,
    required this.serviceName,
    required this.servicePrice,
    this.onBookingComplete, // <-- NEW
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String? selectedTime;
  final List<String> timeSlots = [
    "10:00 AM",
    "11:00 AM",
    "12:00 PM",
    "1:00 PM",
    "2:00 PM",
    "3:00 PM",
    "4:00 PM",
    "5:00 PM",
    "6:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book: ${widget.serviceName}')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.serviceName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(
              widget.servicePrice,
              style: const TextStyle(color: Colors.purple, fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              "Select a time slot",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: timeSlots.map((slot) {
                final selected = slot == selectedTime;
                return ChoiceChip(
                  label: Text(slot),
                  selected: selected,
                  selectedColor: Colors.purple[100],
                  onSelected: (_) {
                    setState(() {
                      selectedTime = slot;
                    });
                  },
                );
              }).toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedTime == null
                    ? null
                    : () {
                  // 1. Add booking
                  BookingStore.bookings.add({
                    "serviceName": widget.serviceName,
                    "servicePrice": widget.servicePrice,
                    "selectedTime": selectedTime,
                    "dateTime": DateTime.now().toString(),
                  });
                  // 2. Call callback to refresh Bookings screen
                  if (widget.onBookingComplete != null) {
                    widget.onBookingComplete!();
                  }
                  // 3. Show dialog
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Booking Confirmed"),
                      content: Text(
                        "You booked ${widget.serviceName} at $selectedTime.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // Close dialog
                            Navigator.pop(
                              context,
                            ); // Back to previous page
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingStore {
  static final List<Map<String, dynamic>> bookings = [];
}
