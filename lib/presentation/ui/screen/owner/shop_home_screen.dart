import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:salonetic/presentation/state_holder/owner_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/owner_today_booking_controller.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/home_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/appointments_management_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/service_management_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/staff_management_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ShopHomeScreen extends StatefulWidget {
  const ShopHomeScreen({super.key});

  @override
  State<ShopHomeScreen> createState() => _ShopHomeScreenState();
}

class _ShopHomeScreenState extends State<ShopHomeScreen> {
  final OwnerShopController _shopController = Get.find<OwnerShopController>();
  final todayCtrl = Get.find<OwnerTodayBookingController>();

  @override
  void initState() {
    super.initState();
    _loadShop();
    todayCtrl.loadTodayBookings();
  }

  Future<void> _loadShop() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token") ?? "";
    await _shopController.loadMyShop(token);
  }

  Future<void> logoutUser(AuthRole owner) async {
    try {
      await FirebaseAuth.instance.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      Get.offAll(()=>HomeScreen());
    } catch (e) {
      Get.snackbar("Logout Failed", e.toString());
    }
  }

  void _editShopNameDialog(OwnerShopController c) async {
    final TextEditingController nameController =
    TextEditingController(text: c.shop?.name ?? "");

    Get.defaultDialog(
      title: "Edit Shop Name",
      content: TextField(
        controller: nameController,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Shop Name",
        ),
      ),
      textConfirm: "Save",
      textCancel: "Cancel",
      onConfirm: () async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString("token") ?? "";

        bool ok = await c.updateShopName(token, nameController.text.trim());

        if (ok) {
          Get.back();
          Get.snackbar("Success", "Shop name updated");

        } else {
          Get.snackbar("Error", c.errorMessage ?? "Failed");
        }
      },
    );
  }

  void _showMapPopup(double lat, double lng) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SizedBox(
          height: 380,
          width: 320,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                child: const Text(
                  "Shop Location",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),

              Expanded(
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(lat, lng),
                    initialZoom: 15,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(lat, lng),
                          width: 40,
                          height: 40,
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 38,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[100],
        elevation: 0,
        title: const Text(
          'Salon Dashboard',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w400, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logoutUser(AuthRole.owner),
          ),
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
        child: GetBuilder<OwnerShopController>(
          builder: (c) {
            if (c.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (c.shop == null) {
              return const Center(
                child: Text(
                  "No shop created yet",
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(18),
              children: [
                GestureDetector(
                  onTap: () =>
                      _showMapPopup(c.shop!.locationLat!, c.shop!.locationLng!),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsets.all(18),
                    margin: const EdgeInsets.only(bottom: 18),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.pink[200],
                          child: const Icon(
                              Icons.store, size: 34, color: Colors.white),
                        ),
                        const SizedBox(width: 16),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c.shop!.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 20),
                            ),
                            Text(
                              "Lat: ${c.shop!.locationLat},\n Lng: ${c.shop!.locationLng}",
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black54),
                            ),
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.pink),
                          onPressed: () => _editShopNameDialog(c),
                        )
                      ],
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _DashboardButton(
                      icon: Icons.group,
                      label: 'Staff',
                      onTap: () => Get.to(() => StaffManagementScreen()),
                    ),
                    _DashboardButton(
                      icon: Icons.design_services,
                      label: 'Services',
                      onTap: () => Get.to(() => ServicesManagementScreen()),
                    ),
                    _DashboardButton(
                      icon: Icons.calendar_today,
                      label: 'Schedule',
                      onTap: () => Get.to(() => AppointmentsManagementScreen()),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                const Text(
                  "Today's Appointments",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Color(0xFF867CEB)),
                ),
                const SizedBox(height: 8),

                GetBuilder<OwnerTodayBookingController>(
                  builder: (controller) {
                    if (controller.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.bookings.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                        ),
                        child: const Text("No appointments found"),
                      );
                    }

                    return Column(
                      children: controller.bookings.map((appt) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(appt.customer,
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Text("${appt.service} • ${appt.time}",
                                      style: const TextStyle(color: Colors.black54)),
                                ],
                              ),
                              Chip(
                                label: Text(appt.status.toUpperCase(),
                                    style: const TextStyle(color: Colors.white)),
                                backgroundColor: _statusColor(appt.status),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  },
                )
              ],
            );
          },
        ),
      ),
    );
  }

  Color _statusColor(String status){
    Color color;
    switch (status) {
      case "confirmed":
        color = Colors.green;
        break;
      case "completed":
        color = Colors.blue;
        break;
      case "rejected":
        color = Colors.red;
        break;
      default:
        color = Colors.orange;
    }
    return color;
  }
}

class _DashboardButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DashboardButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(32),
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: const Color(0xFF40E0D0),
            child: Icon(icon, color: Colors.white, size: 34),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.black)),
        ],
      ),
    );
  }
}
