import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_guard.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/customer/booking_page_screen.dart';

class SalonDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> salon;
  const SalonDetailsScreen({super.key, required this.salon});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> services = [
      {
        "name": "Cut by Senior Stylist (Female)",
        "duration": "1 hr",
        "price": "1000 BDT",
      },
      {
        "name": "Cut by Senior Stylist (Male)",
        "duration": "1 hr",
        "price": "800 BDT",
      },
      {"name": "Facial", "duration": "40 min", "price": "1200 BDT"},
      {"name": "Hair Color", "duration": "1.5 hr", "price": "2500 BDT"},
    ];

    List<Map<String, dynamic>> team = [
      {
        "name": "Joshua",
        "role": "Senior Stylist",
        "rating": 5.0,
        "image": "assets/images/p1.jpeg",
      },
      {
        "name": "Roy",
        "role": "Stylist",
        "rating": 5.0,
        "image": "assets/images/p2.jpeg",
      },
      {
        "name": "Wallace",
        "role": "Colorist",
        "rating": 5.0,
        "image": "assets/images/p3.jpeg",
      },
      {
        "name": "Ava",
        "role": "Junior Stylist",
        "rating": 4.9,
        "image": "assets/images/p4.jpeg",
      },
      {
        "name": "Maya",
        "role": "Hair Therapist",
        "rating": 4.8,
        "image": "assets/images/p5.jpeg",
      },
      {
        "name": "Noah",
        "role": "Barber",
        "rating": 5.0,
        "image": "assets/images/p6.jpeg",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black87),
        title: Text(
          salon['name'],
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border, color: Colors.black87),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                salon['image'],
                height: 185,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),

            // Salon Header
            Row(
              children: [
                Text(
                  salon['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.verified, color: Colors.purple, size: 20),
              ],
            ),
            const SizedBox(height: 5),

            Row(
              children: [
                Text(
                  "${salon['rating']}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                    fontSize: 15,
                  ),
                ),
                const Icon(Icons.star, color: Colors.orange, size: 15),
                Text(
                  " (${salon['reviews']})",
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 3),

            Text(
              salon['location'],
              style: const TextStyle(color: Colors.black54),
            ),
            const Divider(height: 25, thickness: 1.2),

            // Services Section
            const Text(
              "Services",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),

            ...services.map(
                  (svc) => Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              svc['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              svc['duration'],
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 14),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            svc['price'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // -------------------------------------------------------
                          // BOOK BUTTON with LOGIN CHECK + RETURN BACK SUPPORT
                          // -------------------------------------------------------
                          SizedBox(
                            height: 28,
                            child: ElevatedButton(
                              onPressed: () async {
                                // Ask AuthGuard first
                                final ok = await AuthGuard.ensureAuth(AuthRole.customer);
                                if (!ok) return;

                                // If logged in or after login → go to booking
                                Get.to(() => BookingPage(
                                  serviceName: svc['name'],
                                  servicePrice: svc['price'],
                                ));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                minimumSize: const Size(0, 28),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: const Text("Book", style: TextStyle(fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const Divider(height: 32, thickness: 1.2),

            // Team Section
            Row(
              children: [
                const Text(
                  "Team",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: const Text("See all"),
                ),
              ],
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: team.length,
                separatorBuilder: (_, __) => const SizedBox(width: 15),
                itemBuilder: (context, i) {
                  final member = team[i];
                  return SizedBox(
                    width: 80,
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage(member['image']),
                          radius: 28,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${member['rating']}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const Icon(Icons.star,
                                size: 13, color: Colors.orange),
                          ],
                        ),
                        SizedBox(
                          height: 18,
                          child: Text(
                            member['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(
                          height: 16,
                          child: Text(
                            member['role'],
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 10,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const Divider(height: 32, thickness: 1.2),

            const Text(
              "Reviews",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 6),

            Row(
              children: List.generate(
                5,
                    (i) => const Icon(Icons.star, color: Colors.orange, size: 26),
              ),
            ),
            Text(
              "${salon['rating']} (${salon['reviews']})",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),

      // ----------------------------------------------------------------
      // BOTTOM BOOK NOW BUTTON (also login check + return to this screen)
      // ----------------------------------------------------------------
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
        child: ElevatedButton(
          onPressed: () async {
            final ok = await AuthGuard.ensureAuth(AuthRole.customer);
            if (!ok) return;

            Get.to(() => BookingPage(
              serviceName: salon['name'],
              servicePrice: '100',
            ));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            "Book now",
            style: TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ),
    );
  }
}
