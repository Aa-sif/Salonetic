import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_preferences.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_role.dart';
import 'package:salonetic/presentation/ui/screen/auth/auth_service.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';

class AuthGuard {
  static Future<String?> getToken() async {
    return await AuthPreferences.getToken();
  }

  static Future<bool> ensureAuth(AuthRole requiredRole) async {
    final loggedIn = await AuthPreferences.isLoggedIn();

    if (loggedIn) {
      final savedRole = await AuthPreferences.getRole();

      if (savedRole == requiredRole.name) {
        return true;
      }

      final choice = await Get.dialog<bool>(
        AlertDialog(
          title: const Text("Role mismatch"),
          content: Text(
            'You are currently logged in as "$savedRole".\n\n'
                'To continue as "${requiredRole.name}", you must logout.',
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(result: false),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () => Get.back(result: true),
              child: const Text("Logout"),
            ),
          ],
        ),
        barrierDismissible: false,
      );

      if (choice != true) return false;

      await AuthService().signOut();

      final result = await Get.to<bool>(() => SignIn(role: requiredRole));
      return result == true;
    }

    final result = await Get.to<bool>(() => SignIn(role: requiredRole));
    return result == true;
  }
}
