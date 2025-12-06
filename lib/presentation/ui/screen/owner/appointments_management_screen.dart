import 'package:flutter/material.dart';

class AppointmentsManagementScreen extends StatefulWidget {
  const AppointmentsManagementScreen({Key? key}) : super(key: key);

  @override
  State<AppointmentsManagementScreen> createState() =>
      _AppointmentsManagementScreenState();
}

class _AppointmentsManagementScreenState
    extends State<AppointmentsManagementScreen> {
  final List<Map<String, String>> appointments = [
    {
      'customer': 'Jane Doe',
      'service': 'Haircut & Styling',
      'date': '2025-07-25',
      'time': '2:00 PM',
      'status': 'Confirmed',
    },
    {
      'customer': 'Emily Khan',
      'service': 'Facial',
      'date': '2025-07-28',
      'time': '11:30 AM',
      'status': 'Pending',
    },
  ];

  void _toggleStatus(int index) {
    setState(() {
      if (appointments[index]['status'] == 'Confirmed') {
        appointments[index]['status'] = 'Completed';
      } else if (appointments[index]['status'] == 'Pending') {
        appointments[index]['status'] = 'Confirmed';
      } else {
        appointments[index]['status'] = 'Pending';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        elevation: 1,
        title: const Text(
          'Appointments',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDEBFF), Color(0xFFD6B4FE), Color(0xFF40E0D0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: appointments.isEmpty
            ? const Center(
          child: Text(
            'No appointments scheduled!',
            style: TextStyle(fontSize: 18, color: Colors.black54),
          ),
        )
            : ListView.builder(
          itemCount: appointments.length,
          itemBuilder: (context, index) {
            final appt = appointments[index];
            return Card(
              color: Colors.white.withOpacity(0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.only(bottom: 16),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.pink[50],
                  child: const Icon(Icons.person, color: Colors.pink),
                ),
                title: Text(appt['customer']!),
                subtitle: Text(
                  '${appt['service']} • ${appt['date']} at ${appt['time']}',
                  style: const TextStyle(fontSize: 15),
                ),
                trailing: PopupMenuButton<String>(
                  icon: Chip(
                    label: Text(
                      appt['status']!,
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: appt['status'] == 'Confirmed'
                        ? Colors.green
                        : appt['status'] == 'Pending'
                        ? Colors.orange
                        : Colors.blue,
                  ),
                  itemBuilder: (ctx) => [
                    const PopupMenuItem(
                      value: 'toggle',
                      child: Text('Change Status'),
                    ),
                  ],
                  onSelected: (val) {
                    if (val == 'toggle') {
                      _toggleStatus(index);
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
