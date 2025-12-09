import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import 'package:salonetic/presentation/state_holder/shop_search_controller.dart';
import 'package:salonetic/presentation/state_holder/shop_list_controller.dart';
import 'package:salonetic/presentation/ui/screen/customer/salon_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  final ShopListController shopListController = Get.put(ShopListController());
  final ShopSearchController searchController = Get.put(ShopSearchController());

  @override
  void initState() {
    super.initState();

    _initializeData();
  }

  Future<void> _initializeData() async {
    /// 1. Load shops from backend
    await shopListController.getShopList();

    /// 2. After shop list loads, send list into search controller
    if (shopListController.shopList.isNotEmpty) {
      searchController.setInitialList(shopListController.shopList);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<ShopSearchController>(
        builder: (controller) {
          return Column(
            children: [
              // -----------------------------------------------------------------
              // MAP SECTION
              // -----------------------------------------------------------------
              Stack(
                children: [
                  SizedBox(
                    height: 360,
                    child: FlutterMap(
                      options: const MapOptions(
                        initialCenter: LatLng(23.8103, 90.4125),
                        initialZoom: 11,
                      ),
                      children: [
                        // TileLayer(
                        //   urlTemplate:
                        //   "https://cartodb-basemaps-a.global.ssl.fastly.net/light_all/{z}/{x}/{y}.png",
                        //   userAgentPackageName: "com.example.salonetic",
                        // ),

                        TileLayer(
                          urlTemplate: "https://tile.openstreetmap.de/{z}/{x}/{y}.png",
                          userAgentPackageName: "com.example.salonetic",
                        ),
                        // TileLayer(
                        //   urlTemplate: "https://cartodb-basemaps-a.global.ssl.fastly.net/dark_all/{z}/{x}/{y}.png",
                        //   userAgentPackageName: "com.salonetic.app",
                        // ),

                        MarkerLayer(
                          markers: controller.filtered.map((shop) {
                            return Marker(
                              width: 60,
                              height: 60,
                              point: LatLng(
                                shop.locationLat ?? 0,
                                shop.locationLng ?? 0,
                              ),
                              child: const Icon(
                                Icons.location_pin,
                                size: 40,
                                color: Colors.red,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    top: 35,
                    left: 16,
                    right: 16,
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(28),
                      child: TextField(
                        onChanged: controller.search,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search, color: Colors.black54),
                          hintText: "Search salon...",
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(28),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // -----------------------------------------------------------------
              // SORT BUTTONS
              // -----------------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    _sortButton("Top Rated", controller.sortTopRated),
                    const SizedBox(width: 8),
                    _sortButton("A → Z", controller.sortAZ),
                    const SizedBox(width: 8),
                    _sortButton("Z → A", controller.sortZA),
                  ],
                ),
              ),

              // COUNT
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "${controller.filtered.length} venues nearby",
                    style: const TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // LIST
              Expanded(
                child: controller.filtered.isEmpty
                    ? const Center(
                  child: Text("No salons found",
                      style: TextStyle(fontSize: 18, color: Colors.black54)),
                )
                    : ListView.builder(
                    itemCount: controller.filtered.length,
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (context, i) {
                      final shop = controller.filtered[i];
                      return GestureDetector(
                        onTap: (){
                          Get.to(() => SalonDetailsScreen(salon: shop));
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // IMAGE PLACEHOLDER
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(18)),
                                child: Container(
                                  height: 130,
                                  width: double.infinity,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.store,
                                      size: 60, color: Colors.black26),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      shop.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 17),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          (shop.rating ?? 0)
                                              .toStringAsFixed(1),
                                          style: const TextStyle(
                                              color: Colors.orange,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        const Icon(Icons.star,
                                            color: Colors.orange, size: 15),
                                      ],
                                    ),
                                    Text(
                                      "Lat: ${shop.locationLat}, Lng: ${shop.locationLng}",
                                      style: const TextStyle(
                                        color: Colors.black54,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sortButton(String label, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink[300],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(label),
    );
  }
}
