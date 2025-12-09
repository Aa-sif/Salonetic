import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/state_holder/new_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/recently_viewed_controller.dart';
import 'package:salonetic/presentation/state_holder/recommended_shop_controller.dart';
import 'package:salonetic/presentation/state_holder/shop_list_controller.dart';
import 'package:salonetic/presentation/ui/widget/salon_card_slider.dart';
import 'package:salonetic/presentation/ui/widget/category_slider.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showHello = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels > 18 && _showHello) {
        setState(() {
          _showHello = false;
        });
      } else if (_scrollController.position.pixels <= 18 && !_showHello) {
        setState(() {
          _showHello = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6EBFF),
      child: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                height: _showHello ? 52 : 0,
                curve: Curves.easeInOut,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, top: 18, bottom: 0),
                  child: _showHello ? Text(
                    'Salonetic',
                    style: TextStyle(
                      fontFamily: 'PlayfairDisplay',
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                      color: Colors.black87,
                      letterSpacing: 1.2,
                    ),
                  )
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              const CategorySlider(),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 8,
                ),
                child: Text(
                  "Recently viewed",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              GetBuilder<RecentlyViewedController>(
                builder: (controller) {
                  if (controller.loading) {
                    return const SizedBox(
                      height: 150,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.recentShops.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                      child: Text("No recently viewed shops yet",
                        style: TextStyle(color: Colors.black54),
                      ),
                    );
                  }

                  return SalonCardSlider(salons: controller.recentShops);
                },
              ),

              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 3,
                ),
                child: Text(
                  "Recommended",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              GetBuilder<RecommendedShopController>(
                builder: (controller) {
                  if (controller.inProgress) {
                    return const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.errorMessage != null) {
                    return SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          "Error: ${controller.errorMessage}",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    );
                  }

                  if (controller.recommendedShops.isEmpty) {
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text("No recommended shops available"),
                      ),
                    );
                  }

                  return SalonCardSlider(salons: controller.recommendedShops);
                },
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 3,
                ),
                child: Text(
                  "New to Salonetic",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),
              GetBuilder<NewShopController>(
                builder: (controller) {
                  if (controller.inProgress) {
                    return const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.errorMessage != null) {
                    return SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          "Error: ${controller.errorMessage}",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    );
                  }

                  if (controller.newShops.isEmpty) {
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text("No new shops available"),
                      ),
                    );
                  }

                  return SalonCardSlider(salons: controller.newShops);
                },
              ),

              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
                child: Text(
                  "All Shops",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black87,
                  ),
                ),
              ),

              GetBuilder<ShopListController>(
                builder: (controller) {
                  if (controller.inProgress) {
                    return const SizedBox(
                      height: 200,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (controller.errorMessage != null) {
                    return SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          "Error: ${controller.errorMessage}",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    );
                  }

                  if (controller.shopList.isEmpty) {
                    debugPrint("${controller.shopList}");
                    return const SizedBox(
                      height: 120,
                      child: Center(
                        child: Text(
                          "No shops available",
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      ),
                    );
                  }
                  return SalonCardSlider(salons: controller.shopList);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}