import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/appointments_management_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/service_management_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/staff_management_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ShopHomeScreen extends StatelessWidget {
  const ShopHomeScreen({super.key});


  Future<void> logoutUser(AuthRole owner) async {
    try {
      await FirebaseAuth.instance.signOut();

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      Get.offAll(() => SignIn(role: AuthRole.customer));

    } catch (e) {
      Get.snackbar("Logout Failed", e.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> appointments = [
      {
        'customer': 'Jane Doe',
        'service': 'Haircut',
        'time': '11:00 AM',
        'status': 'Confirmed',
      },
      {
        'customer': 'Emily Khan',
        'service': 'Facial',
        'time': '12:30 PM',
        'status': 'Pending',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        elevation: 0,
        title: const Text(
          'Salon Dashboard',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w400,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            logoutUser(AuthRole.owner);
          }, icon: Icon(Icons.logout))
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDEBFF), Color(0xFFD6B4FE), Color(0xFF40E0D0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            // Salon Info Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
              margin: const EdgeInsets.only(bottom: 18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.pink[200],
                    child: const Icon(
                      Icons.store,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Lush Locks Studio',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Banani, Dhaka',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Quick Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _DashboardActionButton(
                  icon: Icons.group,
                  label: 'Staff',
                  onTap: () {
                    Get.to(()=>StaffManagementScreen());
                  },
                  bgColor: const Color(0xFF40E0D0),
                ),
                _DashboardActionButton(
                  icon: Icons.design_services,
                  label: 'Services',
                  onTap: () {
                    Get.to(()=>ServicesManagementScreen());
                  },
                  bgColor: const Color(0xFF40E0D0),
                ),
                _DashboardActionButton(
                  icon: Icons.calendar_month,
                  label: 'Schedule',
                  onTap: () {
                    Get.to(()=>AppointmentsManagementScreen());
                  },
                  bgColor: const Color(0xFF40E0D0),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              "Today's Appointments",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFF867CEB),
              ),
            ),
            const SizedBox(height: 8),
            ...appointments.map(
                  (appt) => Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.pink[50],
                    child: const Icon(Icons.person, color: Colors.pink),
                  ),
                  title: Text(
                    appt['customer']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${appt['service']} • ${appt['time']}'),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: appt['status'] == 'Confirmed'
                          ? Colors.green
                          : Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      appt['status']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            // Quick Stats Card
            Container(
              decoration: BoxDecoration(
                color: Colors.pink[50],
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Stats',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Total Appointments: 14'),
                  Text('This Month Revenue: ৳4,500'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color bgColor;

  const _DashboardActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(32),
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: bgColor,
            radius: 32,
            child: Icon(icon, color: Colors.white, size: 34),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
