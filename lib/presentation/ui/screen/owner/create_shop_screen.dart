import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:salonetic/presentation/state_holder/create_shop_controller.dart';
import 'package:salonetic/presentation/ui/screen/owner/shop_home_screen.dart';

class CreateShopScreen extends StatelessWidget {
  CreateShopScreen({super.key});

  final controller = Get.put(CreateShopController());
  final nameController = TextEditingController();

  final mapController = MapController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Your Shop"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: GetBuilder<CreateShopController>(
        builder: (_) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: nameController,
                  onChanged: controller.setShopName,
                  decoration: InputDecoration(
                    labelText: "Salon Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              const Text(
                "Tap on the map to select shop location",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              Expanded(
                child: FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    initialCenter: LatLng(23.8103, 90.4125),
                    initialZoom: 13,

                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all,
                    ),
                    onTap: (tapPos, point) {
                      controller.setLocation(point);
                    },
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                      "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                      userAgentPackageName: "com.example.salonetic",
                    ),

                    if (controller.selectedLocation != null)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: controller.selectedLocation!,
                            width: 45,
                            height: 45,
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 45,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.loading
                        ? null
                        : () async {
                      final ok = await controller.createShop();
                      if (ok) {
                        Get.offAll(() => const ShopHomeScreen());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    child: controller.loading
                        ? const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    )
                        : const Text(
                      "Create Shop",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
