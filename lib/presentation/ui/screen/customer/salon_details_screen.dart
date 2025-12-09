import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/data/model/shop_model.dart';
import 'package:salonetic/presentation/state_holder/service_controller.dart';
import 'package:salonetic/presentation/state_holder/staff_controller.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/customer/booking_page_screen.dart';

class SalonDetailsScreen extends StatelessWidget {
  final ShopModel salon;

  const SalonDetailsScreen({super.key, required this.salon});

  @override
  Widget build(BuildContext context) {
    final serviceController = Get.put(ServiceController());
    final staffController = Get.put(StaffController());

    serviceController.fetchServices(salon.id);
    staffController.loadStaff(salon.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black87),
        title: Text(
          salon.name,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                "assets/images/default_salon.jpg",
                height: 185,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              salon.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            Text("${salon.rating ?? 0} ⭐"),

            const Divider(height: 30),
            const Text("Services",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),

            GetBuilder<ServiceController>(
              builder: (svcCtrl) {
                if (svcCtrl.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (svcCtrl.services.isEmpty) {
                  return const Text("No services found");
                }

                return Column(
                  children: svcCtrl.services.map((svc) {
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(svc.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16)),
                                  Text("${svc.duration} min",
                                      style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Text("${svc.cost} BDT",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.purple)),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: () async {
                                    final ok = await AuthGuard.ensureAuth(AuthRole.customer);
                                    if (!ok) return;

                                    Get.to(() => BookingPage(
                                      shopId: salon.id,
                                      serviceId: svc.id,
                                      serviceName: svc.name,
                                      servicePrice: "${svc.cost} BDT",
                                    ));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                  ),
                                  child: const Text("Book"),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),

            const Divider(height: 35),

            const Text("Team",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),

            GetBuilder<StaffController>(
              builder: (stCtrl) {
                if (stCtrl.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (stCtrl.staff.isEmpty) {
                  return const Text("No staff members found");
                }

                return SizedBox(
                  height: 110,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: stCtrl.staff.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 15),
                    itemBuilder: (_, i) {
                      final s = stCtrl.staff[i];
                      return Column(
                        children: [
                          const CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage("assets/images/p1.jpeg"),
                          ),
                          const SizedBox(height: 4),
                          Text(s.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 13)),
                          Text(s.role,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey)),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
