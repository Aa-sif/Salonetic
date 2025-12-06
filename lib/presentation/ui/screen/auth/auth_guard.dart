import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salonetic/presentation/ui/screen/auth/sign_in_screen.dart';
import 'auth_preferences.dart';
import 'auth_role.dart';
import 'auth_service.dart';

class AuthGuard {
  static Future<bool> ensureAuth(AuthRole requiredRole) async {
    final loggedIn = await AuthPreferences.isLoggedIn();

    // -----------------------------------------------------------
    // 1. USER ALREADY LOGGED IN
    // -----------------------------------------------------------
    if (loggedIn) {
      final savedRole = await AuthPreferences.getRole();

      // ROLE MATCH — allow access immediately
      if (savedRole == requiredRole.name) {
        return true;
      }

      // ROLE MISMATCH — ask user to logout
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

      // User cancelled the dialog
      if (choice != true) return false;

      // Logout completely
      await AuthService().signOut();

      // After logout → open SignIn again with correct role
      final result = await Get.to<bool>(() => SignIn(role: requiredRole));
      return result == true;
    }

    // -----------------------------------------------------------
    // 2. USER NOT LOGGED IN — send to SignIn
    // -----------------------------------------------------------
    final result = await Get.to<bool>(() => SignIn(role: requiredRole));
    return result == true;
  }
}
