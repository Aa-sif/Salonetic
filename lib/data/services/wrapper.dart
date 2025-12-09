import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/home_screen.dart';
import 'package:salonetic/presentation/ui/screen/main_bottom_nav_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/shop_home_screen.dart';
import 'package:salonetic/presentation/ui/screen/owner/create_shop_screen.dart';
import 'package:salonetic/Data/services/network_caller.dart';
import 'package:salonetic/data/urls.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  bool checking = true;

  @override
  void initState() {
    super.initState();
    routeUser();
  }

  Future<void> routeUser() async {
    final prefs = await AuthPreferences.getRole();
    final loggedIn = await AuthPreferences.isLoggedIn();
    final token = await AuthPreferences.getToken();
    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (!loggedIn || firebaseUser == null || token == null) {
      Get.offAll(() => const HomeScreen());
      return;
    }

    final role = prefs;

    if (role == AuthRole.customer.name) {
      Get.offAll(() => const MainBottomNavScreen());
      return;
    }

    if (role == AuthRole.owner.name) {
      final response = await Get.find<NetworkCaller>().getRequest(
        url: Urls.ownerMyShop,
        token: token,
      );

      if (response.isSuccess) {
        final exists = response.responseData["exists"] ?? false;

        if (exists) {
          Get.offAll(() => const ShopHomeScreen());
        } else {
          Get.offAll(() => CreateShopScreen());
        }
      } else {
        Get.offAll(() => const HomeScreen());
      }
      return;
    }

    Get.offAll(() => const HomeScreen());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
